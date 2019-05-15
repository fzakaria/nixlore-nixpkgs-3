From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [WIP] vscodium: init at 1.33.1
Date: Wed, 15 May 2019 15:57:44 +0000
Message-ID: <60423.rc284330907@nixpkgs.nixlore.dev>
In-Reply-To: <60423.patch.3c97b6e63faa@nixpkgs.nixlore.dev>
References: <60423@nixpkgs.nixlore.dev> <60423.patch.3c97b6e63faa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60423#discussion_r284330907
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -2,38 +2,28 @@
> [...]
> +, isInsiders ? false
>  
> -let
> -  executableName = "code" + lib.optionalString isInsiders "-insiders";
> -  longName = "Visual Studio Code" + lib.optionalString isInsiders " - Insiders";
> -  shortName = "Code" + lib.optionalString isInsiders " - Insiders";
> +# Attributes inherit from specific versions
> +, version, src, sha256, meta, sourceRoot

```suggestion
, version, src, meta, sourceRoot
```
