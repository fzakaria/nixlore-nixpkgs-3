From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Wed, 19 Aug 2026 21:45:14 +0000
Message-ID: <554077.rc3816948200@nixpkgs.nixlore.dev>
In-Reply-To: <554077.patch.2267de5fb31b@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.patch.2267de5fb31b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r3816948200
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260819214514.-4a-ptF6oErbbpSi1Y26hdPD4L_vAPOqIkN8GXF0m24@z>

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    pkg-config
> +  ];
> +
> +  postInstall = ''
> +    mkdir -p $out/share/applications
> +    cp ${desktopItem}/share/applications/*.desktop $out/share/applications/

wouldn't `copyDesktopItems` work here?
