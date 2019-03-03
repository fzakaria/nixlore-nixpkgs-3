From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: support macOS
Date: Sun, 03 Mar 2019 02:25:11 +0000
Message-ID: <56740.rc261849227@nixpkgs.nixlore.dev>
In-Reply-To: <56740.rc261847987@nixpkgs.nixlore.dev>
References: <56740@nixpkgs.nixlore.dev> <56740.rc261847987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56740#discussion_r261849227
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -33,16 +66,29 @@ buildPythonApplication rec {
> [...]
>    '';
>  
>    installPhase = ''
>      runHook preInstall
>      mkdir -p $out
> +    ${if stdenv.isDarwin then ''
> +    mkdir "$out/bin"
> +    ln -s ../Applications/kitty.app/Contents/MacOS/kitty "$out/bin/kitty"

> Can you verify the symlink is correct here?

Yes, I did verify that the `kitty` symlink works:

```console
$ /nix/store/nqyzdmi844za1vqqjh7n2s719ma15y9f-kitty-0.13.3/bin/kitty --version
kitty 0.13.3 created by Kovid Goyal
$ ls -la /nix/store/nqyzdmi844za1vqqjh7n2s719ma15y9f-kitty-0.13.3/bin/
total 16
dr-xr-xr-x  4 root  wheel  136 Dec 31  1969 .
dr-xr-xr-x  6 root  wheel  204 Dec 31  1969 ..
lrwxr-xr-x  1 root  wheel   46 Dec 31  1969 .kitty-wrapped -> ../Applications/kitty.app/Contents/MacOS/kitty
-r-xr-xr-x  1 root  wheel  427 Dec 31  1969 kitty
$ realpath /nix/store/nqyzdmi844za1vqqjh7n2s719ma15y9f-kitty-0.13.3/bin/.kitty-wrapped
/nix/store/nqyzdmi844za1vqqjh7n2s719ma15y9f-kitty-0.13.3/Applications/kitty.app/Contents/MacOS/kitty
```
