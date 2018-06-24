From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowfox-updater: init at 1.5.2
Date: Sun, 24 Jun 2018 21:55:47 +0000
Message-ID: <42313.rc197654140@nixpkgs.nixlore.dev>
In-Reply-To: <42313.patch.231d02f80052@nixpkgs.nixlore.dev>
References: <42313@nixpkgs.nixlore.dev> <42313.patch.231d02f80052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42313#discussion_r197654140
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowfox/default.nix b/pkgs/tools/networking/shadowfox/default.nix
> @@ -0,0 +1,18 @@
> +{ fetchFromGitHub, buildGoPackage }:
> +
> +buildGoPackage rec {
> +  name = "shadowfox-updater-${version}";

The package in `all-packages.nix` is called `shadowfox`. It should have the same name here to avoid confusion (not `shadowfox-updater`).
