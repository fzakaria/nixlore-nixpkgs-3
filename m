From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 17 Jan 2019 03:42:17 +0000
Message-ID: <48637.rc248530635@nixpkgs.nixlore.dev>
In-Reply-To: <48637.rc248513938@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev> <48637.rc248513938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r248530635
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/services/elementary-settings-daemon/default.nix b/pkgs/desktops/elementary/services/elementary-settings-daemon/default.nix
> @@ -0,0 +1,139 @@
> [...]
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      inherit tzdata;
> +    })
> +    (fetchurl {
> +      url = https://git.launchpad.net/~ubuntu-desktop/ubuntu/+source/gnome-settings-daemon/plain/debian/patches/45_suppress-printer-may-not-be-connected-notification.patch?id=ubuntu/3.30.1.2-1ubuntu3;

I actually don't like how I'm fetching all these patches because it's a pain to update. Though it isn't frequent.

Perhaps I could fetch this repo as another src and just apply all the patches during the `patchPhase` manually.
