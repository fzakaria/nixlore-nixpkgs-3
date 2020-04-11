From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 20:38:33 +0000
Message-ID: <82920.rc407108419@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.9ad5197657cf@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.9ad5197657cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407108419
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
> +    sha256 = "0s45bjsja2nkjhjcd2gx6hbby49v1d6r6553l6jfainycf6dh7xy";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

Can't you set `dontBuild = true;` instead?
