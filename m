From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgis: allow on Darwin
Date: Sun, 28 Jul 2019 06:23:50 +0000
Message-ID: <65460.rc307987308@nixpkgs.nixlore.dev>
In-Reply-To: <65460.rc307987259@nixpkgs.nixlore.dev>
References: <65460@nixpkgs.nixlore.dev> <65460.rc307987259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65460#discussion_r307987308
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -43,14 +45,13 @@ stdenv.mkDerivation rec {
> [...]
> -  preInstall = ''
>      mkdir -p $out/bin
> +    ln -s ${postgresql}/bin/postgres $out/bin/postgres
>    '';
>  
>    # create aliases for all commands adding version information
>    postInstall = ''
> +    rm $out/bin/postgres

Never mind, I just saw the reason in the PR description :man_facepalming:. Perhaps a comment in the code to highlight the issue?
