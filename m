From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Sun, 01 Mar 2020 14:48:14 +0000
Message-ID: <80931.rc386113995@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc386113741@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc386113741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r386113995
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/smartdns/default.nix b/pkgs/tools/networking/smartdns/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchFromGitHub, openssl, fetchpatch }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "smartdns";
> +  version = "30"; # This would be used later in the next release as the FHS commit would be integrated into realse 31.

It would be very soon to get the release 31 released from upstream, so I think it would be easier for me :)

Since this code (pin the `src` to this commit) is only temporary, I suppose one comment beside the `version` is enough to inform others. For the future, we don't expect we need to apply any patches on it.
