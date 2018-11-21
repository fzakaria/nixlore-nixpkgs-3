From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Rust cross compilation
Date: Wed, 21 Nov 2018 09:08:37 +0000
Message-ID: <50866.rc235302919@nixpkgs.nixlore.dev>
In-Reply-To: <50866.rc235238605@nixpkgs.nixlore.dev>
References: <50866@nixpkgs.nixlore.dev> <50866.rc235238605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50866#discussion_r235302919
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libpfm/default.nix b/pkgs/development/libraries/libpfm/default.nix
> @@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
>  
>    installFlags = "DESTDIR=\${out} PREFIX= LDCONFIG=true";
>  
> +  makeFlags = [
> +    "ARCH=${stdenv.targetPlatform.uname.processor}"

Our processor is equivalent to uname's machine:

```
$ uname --machine
x86_64
$ uname --processor
unknown
```

```
$ nix-repl> stdenv.targetPlatform.uname.processor
"x86_64"
```
