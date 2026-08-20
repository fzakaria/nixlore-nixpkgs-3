From: "jim-ww" <jim-ww@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Thu, 20 Aug 2026 08:24:08 +0000
Message-ID: <554077.rc3819836869@nixpkgs.nixlore.dev>
In-Reply-To: <554077.rc3816948200@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.rc3816948200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r3819836869
X-GitHub-Login: jim-ww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260820082408.VuqMgdEI6BvFYF17HfHytkldizmQUltjj6Vd9jrVLfo@z>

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

fixed, using `copyDesktopItems` now.
