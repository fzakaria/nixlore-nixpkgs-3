From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-vscode.cpptools: 0.23.1 -> 0.24.0
Date: Mon, 08 Jul 2019 23:30:11 +0000
Message-ID: <64429.rc301341266@nixpkgs.nixlore.dev>
In-Reply-To: <64429.patch.ca13e2b5e3a1@nixpkgs.nixlore.dev>
References: <64429@nixpkgs.nixlore.dev> <64429.patch.ca13e2b5e3a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64429#discussion_r301341266
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/cpptools/default.nix b/pkgs/misc/vscode-extensions/cpptools/default.nix
> @@ -30,25 +33,39 @@ assert gdbUseFixed -> null != gdb;
> [...]
> +
> +    unpackPhase = ''
> +      runHook preUnpack
> +      unzip -d $name $src || true
> +      runHook postUnpack
> +    '';
> +
>      patchPhase = ''

I think a more appropriate phase for this would be `postFixup`?
