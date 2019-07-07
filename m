From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suricata: init at 4.1.4
Date: Sun, 07 Jul 2019 20:20:33 +0000
Message-ID: <64166.rc300883589@nixpkgs.nixlore.dev>
In-Reply-To: <64166.rc300832938@nixpkgs.nixlore.dev>
References: <64166@nixpkgs.nixlore.dev> <64166.rc300832938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64166#discussion_r300883589
X-GitHub-Login: JohnAZoidberg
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

Is it necessary to pass the name attribute to fetchurl?
