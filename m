From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mousetweaks: init at 3.32.0
Date: Wed, 24 Apr 2019 19:36:43 +0000
Message-ID: <60176.rc278285347@nixpkgs.nixlore.dev>
In-Reply-To: <60176.patch.08588e7c3fac@nixpkgs.nixlore.dev>
References: <60176@nixpkgs.nixlore.dev> <60176.patch.08588e7c3fac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60176#discussion_r278285347
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/mousetweaks/default.nix b/pkgs/applications/accessibility/mousetweaks/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, glib, gtk3, gsettings-desktop-schemas
> +, libX11, libXtst, libXfixes, libXcursor
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "mousetweaks";
> +  version = "3.32.0";
> +
> +  src = fetchFromGitLab {

Please switch to fetching from gnome mirror, it is geographically distributed:

https://github.com/NixOS/nixpkgs/blob/5654a3d968b4bcb2a718537711eb2ed2cb418a8f/pkgs/applications/misc/orca/default.nix#L16-L19

It should also allow us to get rid of `autoreconfHook`.
