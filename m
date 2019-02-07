From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/manual: warn on missing xml:id
Date: Thu, 07 Feb 2019 15:43:29 +0000
Message-ID: <55396.rc254737719@nixpkgs.nixlore.dev>
In-Reply-To: <55396.rc254736988@nixpkgs.nixlore.dev>
References: <55396@nixpkgs.nixlore.dev> <55396.rc254736988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55396#discussion_r254737719
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -265,6 +265,7 @@ in rec {
>        xsltproc \
>          ${manualXsltprocOptions} \
>          --stringparam target.database.document "${olinkDB}/olinkdb.xml" \
> +        --stringparam id.warnings "1" \

Well, this seems to only impact HTML documents. But adding it to the global options may be better if someone only tests it with some other version without generating the HTML. Not too sure really. What do you think ?
