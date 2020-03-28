From: "jollheef" <jollheef@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.0.4 -> 2.1.0
Date: Sat, 28 Mar 2020 15:05:19 +0000
Message-ID: <83577.rc399672209@nixpkgs.nixlore.dev>
In-Reply-To: <83577.rc399669993@nixpkgs.nixlore.dev>
References: <83577@nixpkgs.nixlore.dev> <83577.rc399669993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83577#discussion_r399672209
X-GitHub-Login: jollheef
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/codeql/default.nix b/pkgs/development/tools/analysis/codeql/default.nix
> @@ -12,15 +12,15 @@
> [...]
> +  version = "2.1.0";
>  
>    dontConfigure = true;
>    dontBuild = true;
>    dontStrip = true;
>  
>    src = fetchzip {
>      url = "https://github.com/github/codeql-cli-binaries/releases/download/v${version}/codeql.zip";

There are no binaries in the repo itself, so fetchFromGitHub is cannot be used here.
