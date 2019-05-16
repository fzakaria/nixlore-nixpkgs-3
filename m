From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] peercoin: init 0.6.2
Date: Thu, 16 May 2019 10:54:12 +0000
Message-ID: <26508.rc284650226@nixpkgs.nixlore.dev>
In-Reply-To: <26508.patch.0d857af28673@nixpkgs.nixlore.dev>
References: <26508@nixpkgs.nixlore.dev> <26508.patch.0d857af28673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26508#discussion_r284650226
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/peercoin.nix b/pkgs/applications/altcoins/peercoin.nix
> @@ -0,0 +1,54 @@
> [...]
> +, protobuf, utillinux, qt4, qrencode
> +, withGui, libevent }:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec {
> +
> +  name = "peercoin" + (toString (optional (!withGui) "d")) + "-" + version;
> +  version = "0.6.2ppc";

Looks like this can be bumped.
