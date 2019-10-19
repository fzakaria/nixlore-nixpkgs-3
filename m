From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Sat, 19 Oct 2019 21:15:03 +0000
Message-ID: <71212.rc336754131@nixpkgs.nixlore.dev>
In-Reply-To: <71212.rc336733684@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev> <71212.rc336733684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#discussion_r336754131
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome3/flashback.nix b/nixos/tests/gnome3/flashback.nix
> @@ -0,0 +1,95 @@
> [...]
> +let
> +
> +  baseConfig = {
> +    imports = [ ../common/user-account.nix ];
> +
> +    services.xserver.enable = true;
> +
> +    services.xserver.displayManager.gdm.enable = false;

Hmm, it seems in the `gnome3-xorg` test, and in the past gnome3 module enabled gdm and then it got removed and this got added. And I've copied it here.

Actual issue with why we don't test with gdm is https://github.com/NixOS/nixpkgs/issues/66443.
