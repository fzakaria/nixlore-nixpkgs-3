From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 20:41:43 +0000
Message-ID: <82920.rc407108716@nixpkgs.nixlore.dev>
In-Reply-To: <82920.patch.be50d18b8234@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.patch.be50d18b8234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407108716
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jitsi-videobridge/default.nix b/pkgs/servers/jitsi-videobridge/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
> +
> +  unpackPhase = ''

Please set `unpackCmd = "${dpkg}/bin/dpkg-deb -x $src .";` instead (and remove `dpkg` from `nativeBuildInputs)
