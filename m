From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuntox: init at 0.0.8
Date: Fri, 05 Jul 2019 01:51:06 +0000
Message-ID: <32823.rc300520169@nixpkgs.nixlore.dev>
In-Reply-To: <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
References: <32823@nixpkgs.nixlore.dev> <32823.patch.683fd1dbfef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32823#discussion_r300520169
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/tuntox/default.nix b/pkgs/tools/networking/tuntox/default.nix
> @@ -0,0 +1,45 @@
> +{ stdenv, fetchFromGitHub, fetchpatch, pkgconfig, libtoxcore, libsodium, libevent }:
> +
> +stdenv.mkDerivation rec {
> +  name = "tuntox-${version}";

Please replace with `pname = "tuntox";` and then you can drop `name` as it will be implied.
