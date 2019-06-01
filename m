From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.ms-python.python: 2018.12.1 -> 2019.6.22090
Date: Sat, 01 Jun 2019 00:35:50 +0000
Message-ID: <55149.rc289584233@nixpkgs.nixlore.dev>
In-Reply-To: <55149.rc289238960@nixpkgs.nixlore.dev>
References: <55149@nixpkgs.nixlore.dev> <55149.rc289238960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55149#discussion_r289584233
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/python/default.nix b/pkgs/misc/vscode-extensions/python/default.nix
> @@ -14,16 +14,48 @@ assert ctagsUseFixed -> null != ctags;
> [...]
> +  }."${arch}";
> +
> +  # version is languageServerVersion in the package.json
> +  languageServer = extractNuGet rec {
> +    name = "Python-Language-Server";
> +    version = "0.2.82";
> +
> +    src = fetchurl {

Yep completely agree here. Perhaps a todo should be added though for when that's resolved.
