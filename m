From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: warn on missing xml:id
Date: Thu, 07 Feb 2019 15:41:55 +0000
Message-ID: <55396.rc254736988@nixpkgs.nixlore.dev>
In-Reply-To: <55396.patch.4c0230eb566d@nixpkgs.nixlore.dev>
References: <55396@nixpkgs.nixlore.dev> <55396.patch.4c0230eb566d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55396#discussion_r254736988
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -265,6 +265,7 @@ in rec {
>        xsltproc \
>          ${manualXsltprocOptions} \
>          --stringparam target.database.document "${olinkDB}/olinkdb.xml" \
> +        --stringparam id.warnings "1" \

You're my hero for this. Maybe better to extend this list: https://github.com/NixOS/nixpkgs/blob/4c0230eb566d48d7021f567897ee6d630c35a04a/nixos/doc/manual/default.nix#L132 ?
