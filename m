From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libspnav: init at 2.3.0
Date: Tue, 02 Feb 2021 21:46:15 +0000
Message-ID: <75866.rc568952815@nixpkgs.nixlore.dev>
In-Reply-To: <75866.patch.4f19003feccd@nixpkgs.nixlore.dev>
References: <75866@nixpkgs.nixlore.dev> <75866.patch.4f19003feccd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75866#discussion_r568952815
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/spacenavd/default.nix b/pkgs/misc/drivers/spacenavd/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  configureFlags = [ "--disable-debug"];
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://spacenav.sourceforge.net/";
> +    description = "Device driver and SDK for 3Dconnexion 3D input devices";
> +    longDescription = "A free, compatible alternative, to the proprietary 3Dconnexion device driver and SDK, for their 3D input devices (called 'space navigator', 'space pilot', 'space traveller', etc)";
> +    license = licenses.gpl3;

`gpl3` is unclear, use `gpl3Plus` or `gpl3Only`. See https://discourse.nixos.org/t/lib-licenses-gpl3-co-are-now-deprecated/8206 for more details.
