From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/postgresql: support 0750 for data directory
Date: Fri, 14 Feb 2020 18:41:40 +0000
Message-ID: <65245.rc379585392@nixpkgs.nixlore.dev>
In-Reply-To: <65245.rc312792353@nixpkgs.nixlore.dev>
References: <65245@nixpkgs.nixlore.dev> <65245.rc312792353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65245#discussion_r379585392
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql.nix b/nixos/tests/postgresql.nix
> @@ -69,5 +69,47 @@ let
>  in
>    (mapAttrs' (name: package: { inherit name; value=make-postgresql-test name package false;}) postgresql-versions) // {
>      postgresql_11-backup-all = make-postgresql-test "postgresql_11-backup-all" postgresql-versions.postgresql_11 true;
> +
> +    postgresql_dirmode_change =

I had to remove it, as I don't want to support old pgs, and new ones work fine.
