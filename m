From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envelope: init at 0.0.4
Date: Fri, 11 Oct 2019 22:12:50 +0000
Message-ID: <70763.rc334191080@nixpkgs.nixlore.dev>
In-Reply-To: <70763.patch.5075996b5921@nixpkgs.nixlore.dev>
References: <70763@nixpkgs.nixlore.dev> <70763.patch.5075996b5921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70763#discussion_r334191080
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/envelope/default.nix b/pkgs/applications/office/envelope/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +    pantheon.vala
> +    pkgconfig
> +    python3
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    git

git here appears to be optional https://github.com/cjfloss/envelope/blob/master/src/meson.build#L8 and we shouldn't need it.
