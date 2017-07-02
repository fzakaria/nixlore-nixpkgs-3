From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Sun, 02 Jul 2017 22:04:47 +0000
Message-ID: <25654.rc125193675@nixpkgs.nixlore.dev>
In-Reply-To: <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.patch.6fdcc7f5b43b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r125193675
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix b/pkgs/misc/cups/drivers/mfcl2700dncupswrapper/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  src = fetchurl {
> +    url = "http://download.brother.com/welcome/dlf102086/${name}.i386.deb";
> +    sha256 = "07w48mah0xbv4h8vsh1qd5cd4b463bx8y6gc5x9pfgsxsy6h6da1";
> +  };
> +
> +  nativeBuildInputs = [ dpkg makeWrapper ];
> +
> +  phases = [ "installPhase" ];

@FRidh doesn't like skipping phases like this, although it's documented in the manual as a method to do things. Not sure what others think about it.
