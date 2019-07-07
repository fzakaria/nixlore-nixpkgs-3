From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: init at 4.1.4
Date: Sun, 07 Jul 2019 17:40:37 +0000
Message-ID: <64166.rc300877476@nixpkgs.nixlore.dev>
In-Reply-To: <64166.rc300832938@nixpkgs.nixlore.dev>
References: <64166@nixpkgs.nixlore.dev> <64166.rc300832938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64166#discussion_r300877476
X-GitHub-Login: magenbluten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ids/suricata/default.nix b/pkgs/applications/networking/ids/suricata/default.nix
> @@ -0,0 +1,131 @@
> [...]
> +
> +in
> +stdenv.mkDerivation rec {
> +  version = "4.1.4";
> +  name = "suricata-${version}";
> +
> +  src = fetchurl {
> +    name = "${name}.tar.gz";

what exactly do you mean? yes a source tarball needs to be fetched. but a git url could also be used if that should be what you mean?
