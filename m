From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Sun, 01 Mar 2020 14:47:25 +0000
Message-ID: <80931.rc386113926@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc386113741@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc386113741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r386113926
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

No, this would be disgusting to change the way of compiling and installing. By now, for release 31, we only need to change the `rev` and the` version`
