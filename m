From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 11 Apr 2020 23:21:46 +0000
Message-ID: <82920.rc407122088@nixpkgs.nixlore.dev>
In-Reply-To: <82920.rc407108702@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev> <82920.rc407108702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r407122088
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jicofo/default.nix b/pkgs/servers/jicofo/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  phases = [ "unpackPhase" "installPhase" "fixupPhase" ];
> +
> +  unpackPhase = ''

TIL. Changed it to `unpackCmd = "${dpkg}/bin/dpkg-deb -x $src debcontents";` to unpack into single directory.
