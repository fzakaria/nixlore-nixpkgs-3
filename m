From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 21 Oct 2019 07:34:11 +0000
Message-ID: <60788.rc336871241@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc336807329@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc336807329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r336871241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -22,6 +22,16 @@ let
>        ${cfg.extraConfig}
>      '';
>  
> +  ensureDatabasesOpts = {

I see the point of that discussion, but to be honest I don't care. I don't need this functionality, I just added it because people asked for it and I will happily remove it when there's a consensus that we don't want this kind of functionality.
Without this extension of the postgresql module I can not load the schema on creation of the database, which is something multiple people had asked for.
