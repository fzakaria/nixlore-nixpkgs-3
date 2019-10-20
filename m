From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Sun, 20 Oct 2019 10:29:45 +0000
Message-ID: <71212.rc336772695@nixpkgs.nixlore.dev>
In-Reply-To: <71212.rc336733684@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev> <71212.rc336733684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#discussion_r336772695
X-GitHub-Login: hedning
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

Huh, that's weird, GDM X11 does indeed launch an X11 session, never mind me.
