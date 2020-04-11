From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 20:40:48 +0000
Message-ID: <82920.rc407108646@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.be50d18b8234@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.be50d18b8234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407108646
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
> +    sha256 = "0n4c5iz5gwsa142ihm1bd48k71crwls6fgfm4i0wgzvvxhgs213a";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];

same as above.
