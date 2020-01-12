From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Sun, 12 Jan 2020 18:12:15 +0000
Message-ID: <74893.rc365600776@nixpkgs.nixlore.dev>
In-Reply-To: <74893.rc365540807@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.rc365540807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r365600776
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  checkInputs = [ autoPatchelfHook ];
> +
> +  # The test executables aren't able to find libmkldnn.so through
> +  # LD_LIBRARY_PATH, so patch them.
> +  doCheck = true;
> +  preCheck = ''
> +    addAutoPatchelfSearchPath $PWD/src
> +    autoPatchelf tests examples

Actually, I'm a liar: the tests do build, run, and pass just fine without the autopatchelf hook and just
```nix
  preCheck = ''
    export LD_LIBRARY_PATH=$PWD/src
  '';
```

but we then later run into issues at installation and dependency resolution time . . . 

```
checking for references to /build/ in /nix/store/3g8jhc6iwipb22a03grlif5y6bddb09j-dnnl-1.1.2-doc...
automatically fixing dependencies for ELF files
searching for dependencies of /nix/store/yixg9d3dfryiypffdn90zl30z6kk0yz7-dnnl-1.1.2/lib/libdnnl.so.1.1
  libstdc++.so.6 -> not found!
  libgomp.so.1 -> not found!
builder for '/nix/store/11bqvbfw2a3sxjpyfg3fycva2mxm408i-dnnl-1.1.2.drv' failed with exit code 1
error: build of '/nix/store/11bqvbfw2a3sxjpyfg3fycva2mxm408i-dnnl-1.1.2.drv' failed
```

Since we actually depend on the patchelf hook for mutating the installed binaries themselves, I will update the comment to accurately describe the state of the world!
