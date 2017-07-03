From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Mon, 03 Jul 2017 07:18:22 +0000
Message-ID: <25654.rc125222598@nixpkgs.nixlore.dev>
In-Reply-To: <25654.rc125193675@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.rc125193675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r125222598
X-GitHub-Login: FRidh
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

@0xABAB the attribute `phases` is documented mentioning it can be used for skipping phases but I don't think its explicitly recommended to use it for skipping phases. The issue is that sometimes logic in some of the phases is needed but not executed because the phases are introduced. A common case is multiple outputs.
