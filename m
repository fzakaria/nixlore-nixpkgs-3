From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 0.23.1 -> 0.24.0
Date: Mon, 08 Jul 2019 23:54:31 +0000
Message-ID: <64429.rc301346651@nixpkgs.nixlore.dev>
In-Reply-To: <64429.patch.ca13e2b5e3a1@nixpkgs.nixlore.dev>
References: <64429@nixpkgs.nixlore.dev> <64429.patch.ca13e2b5e3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64429#discussion_r301346651
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/cpptools/default.nix b/pkgs/misc/vscode-extensions/cpptools/default.nix
> @@ -30,25 +33,37 @@ assert gdbUseFixed -> null != gdb;
> [...]
>        mkdir -p "$out/bin"
> -      find . -mindepth 1 -maxdepth 1 | xargs cp -a -t "$out/bin"
> +      cp -a -t "$out/bin" ./bin/*
> +      runHook postInstall
> +    '';
> +
> +    postFixup = ''
> +      elfInterpreter="${stdenv.glibc.out}/lib/ld-linux-x86-64.so.2"

```suggestion
      elfInterpreter=$(cat $NIX_CC/nix-support/dynamic-linker)
```
