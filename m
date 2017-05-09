From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add support for Brother MFC-L2700DN
Date: Tue, 09 May 2017 19:30:31 +0000
Message-ID: <25654.rc115581181@nixpkgs.nixlore.dev>
In-Reply-To: <25654.patch.ba096d8ddf26@nixpkgs.nixlore.dev>
References: <25654@nixpkgs.nixlore.dev> <25654.patch.ba096d8ddf26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25654#discussion_r115581181
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix b/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Brother MFC-L2700DN LPR driver";
> +    homepage = "http://www.brother.com/";
> +    license = stdenv.lib.licenses.unfree;
> +    maintainers = [ stdenv.lib.maintainers.tv ];
> +    platforms = stdenv.lib.platforms.linux;

The binary package added is i386-specific. This should be limited here.
