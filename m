From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codeql: 2.0.4 -> 2.1.0
Date: Sat, 28 Mar 2020 14:45:03 +0000
Message-ID: <83577.rc399669993@nixpkgs.nixlore.dev>
In-Reply-To: <83577.patch.679fc685c805@nixpkgs.nixlore.dev>
References: <83577@nixpkgs.nixlore.dev> <83577.patch.679fc685c805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83577#discussion_r399669993
X-GitHub-Login: bhipple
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

The release archives from github are not necessarily stable (e.g., they're generated dynamically and may change compression algorithm, modifying the `sha256`.  Can you use `fetchFromGitHub` instead?
