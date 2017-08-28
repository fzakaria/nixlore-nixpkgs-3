From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-client 2.3.2
Date: Mon, 28 Aug 2017 20:09:21 +0000
Message-ID: <28645.rc135620857@nixpkgs.nixlore.dev>
In-Reply-To: <28645.rc135619032@nixpkgs.nixlore.dev>
References: <28645@nixpkgs.nixlore.dev> <28645.rc135619032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28645#discussion_r135620857
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  preConfigure = ''
> +    cmakeFlags="$cmakeFlags -DOEM_THEME_DIR=$(realpath ./nextcloudtheme) ../client"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Nextcloud themed desktop client";
> +    homepage = https://nextcloud.com;
> +    maintainers = [ ];

Thank you, I did, and fixed that now.
