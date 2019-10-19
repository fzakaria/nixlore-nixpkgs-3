From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.gnome3-flashback: init
Date: Sat, 19 Oct 2019 11:34:25 +0000
Message-ID: <71212.rc336733684@nixpkgs.nixlore.dev>
In-Reply-To: <71212.patch.f7fed7d2c95b@nixpkgs.nixlore.dev>
References: <71212@nixpkgs.nixlore.dev> <71212.patch.f7fed7d2c95b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71212#discussion_r336733684
X-GitHub-Login: jtojnar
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

Could you add a comment why this is done? I do not think `git blame` will carry to the original file
