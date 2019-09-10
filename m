From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 10 Sep 2019 18:53:34 +0000
Message-ID: <68014.rc322907627@nixpkgs.nixlore.dev>
In-Reply-To: <68014.rc322845536@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev> <68014.rc322845536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#discussion_r322907627
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  # the test executables aren't able to find libmkldnn.so through LD_LIBRARY_PATH, so patch them.
> +  checkInputs = [ autoPatchelfHook ];
> +  preCheck = ''
> +    addAutoPatchelfSearchPath $PWD/src
> +    autoPatchelf tests examples
> +  '';
> +

Another options would be 
```
  preCheck = ''export LD_LIBRARY_PATH=$PWD/src:$LD_LIBRARY_PATH'';
```
 When i tried originally, i left off the export, and that seems to make a difference in some cases.

Problem with this, is that during the fixup, it might then discover the built shared libraries and try to link against them in the build directory, which is not what we want, and the derivation will fail
