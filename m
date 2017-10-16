From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpdump: init at 2017-09-29
Date: Mon, 16 Oct 2017 08:05:22 +0000
Message-ID: <30461.rc144777830@nixpkgs.nixlore.dev>
In-Reply-To: <30461.patch.869cea0329aa@nixpkgs.nixlore.dev>
References: <30461@nixpkgs.nixlore.dev> <30461.patch.869cea0329aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30461#discussion_r144777830
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bgpdump/default.nix b/pkgs/tools/networking/bgpdump/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchzip, autoconf, zlib, bzip2 }:
> +
> +stdenv.mkDerivation rec {
> +  name = "bgpdump-94a0e724b335";

The version should be in date format, so `2017-09-29`. In nix, the version number has to start with a digit, and commit hashes can start with letters, so using a date that points to when the commit happened is preferred to using the commit hash itself for 'unstable' versions.
