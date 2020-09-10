From: "lostnet" <lostnet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] couchdb: add support for version 3.0.0
Date: Thu, 10 Sep 2020 19:29:08 +0000
Message-ID: <84246.rc486584427@nixpkgs.nixlore.dev>
In-Reply-To: <84246.rc485734351@nixpkgs.nixlore.dev>
References: <84246@nixpkgs.nixlore.dev> <84246.rc485734351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84246#discussion_r486584427
X-GitHub-Login: lostnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/couchdb/3.0.0.nix b/pkgs/servers/http/couchdb/3.0.0.nix
> @@ -0,0 +1,52 @@
> [...]
> +, coreutils, bash, makeWrapper, python3 }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "couchdb";
> +  version = "3.1.0";
> +
> +
> +  # when updating this, please consider bumping the OTP version

This is from the 2.0.0.nix and is referring to the erlang/otp version. I removed it entirely since the current version for erlang in nixos is 22 and couchdb3 accepts 22.X, but I will hardcode it to `erlang = erlangR22` since couchdb3's pinning is unlikely to keep up with nix's default erlang.
