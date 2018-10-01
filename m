From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustPackage now installs binaries to bin and libraries to lib
Date: Mon, 01 Oct 2018 13:04:54 +0000
Message-ID: <47556.rc221600475@nixpkgs.nixlore.dev>
In-Reply-To: <47556.patch.541475ff7cd0@nixpkgs.nixlore.dev>
References: <47556@nixpkgs.nixlore.dev> <47556.patch.541475ff7cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47556#discussion_r221600475
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -93,8 +93,11 @@ in stdenv.mkDerivation (args // {
> [...]
>      runHook preInstall
> -    mkdir -p $out/bin
> -    find target/release -maxdepth 1 -executable -type f -exec cp "{}" $out/bin \;
> +    mkdir -p $out/bin $out/lib
> +    find target/release -maxdepth 1 -type f -executable ! \( -regex ".*.\(so.[0-9]\|so\|a\|dylib\)" \) -print0 | xargs -r -0 cp -t $out/bin
> +    find target/release -maxdepth 1 -regex ".*.\(so.[0-9]\|so\|a\|dylib\)" -print0 | xargs -r -0 cp -t $out/lib
> +    rmdir $out/bin 2>/dev/null || true
> +    rmdir $out/lib 2>/dev/null || true

Just found out that rmdir has a `--ignore-fail-on-non-empty` flag.

```
rmdir --ignore-fail-on-empty $out/lib $out/bin
```
