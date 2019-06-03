From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Make systemd support configurable
Date: Mon, 03 Jun 2019 08:14:16 +0000
Message-ID: <61581.rc289730303@nixpkgs.nixlore.dev>
In-Reply-To: <61581.patch.549ad30497e4@nixpkgs.nixlore.dev>
References: <61581@nixpkgs.nixlore.dev> <61581.patch.549ad30497e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61581#discussion_r289730303
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -6,6 +6,9 @@ let
>        , glibc, zlib, readline, openssl, icu, systemd, libossp_uuid
>        , pkgconfig, libxml2, tzdata
>  
> +      # This is important to obtain a version of `libpq` that does not depend on systemd.
> +      , enableSystemd ? (lib.versionAtLeast "9.6" version && !stdenv.isDarwin)

maybe also add an assert that systemd can't be null when `enableSystemd = true`. Though this is minor
