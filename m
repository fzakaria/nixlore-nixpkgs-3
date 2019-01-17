From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 03:39:50 +0000
Message-ID: <48637.rc248530319@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248529696@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248529696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248530319
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/desktop/elementary-gsettings-schemas/default.nix b/pkgs/desktops/elementary/desktop/elementary-gsettings-schemas/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    plank
> +  ] ++ extraGSettingsOverridePackages;
> +
> +in
> +
> +with stdenv.lib;
> +
> +runCommand "elementary-gsettings-desktop-schemas" {}

What we really need is a proper dconf module with db generation https://github.com/NixOS/nixpkgs/issues/42053#issuecomment-426494778
