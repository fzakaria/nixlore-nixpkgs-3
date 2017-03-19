From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gargoyle: init at 2017-03-12
Date: Sun, 19 Mar 2017 18:35:57 +0000
Message-ID: <24032.rc106814495@nixpkgs.nixlore.dev>
In-Reply-To: <24032.patch.9d38774a2834@nixpkgs.nixlore.dev>
References: <24032@nixpkgs.nixlore.dev> <24032.patch.9d38774a2834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24032#discussion_r106814495
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gargoyle/default.nix b/pkgs/games/gargoyle/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +  '';
> +
> +  buildPhase = "jam -j$NIX_BUILD_CORES";
> +
> +  installPhase = if stdenv.isDarwin then (builtins.readFile ./darwin.sh) else ''
> +    jam -j$NIX_BUILD_CORES install
> +    mkdir -p "$out/bin"
> +    ln -s ../libexec/gargoyle/gargoyle "$out/bin"

the link target is not installed on linux:

```
$ [nix-shell:/nix/store/c2x2l9cy59qr20msbfjxaiji90906a8x-gargoyle-2017-03-12]$ ls -la bin/gargoyle
lrwxrwxrwx 1 root root 28 Jan  1  1970 bin/gargoyle -> ../libexec/gargoyle/gargoyle
$ bin/gargoyle                                                                      
bash: bin/gargoyle: No such file or directory
```
