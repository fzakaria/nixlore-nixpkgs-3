From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wire-desktop: refactor to add Darwin support
Date: Tue, 23 Jul 2019 20:54:22 +0000
Message-ID: <64931.rc306528356@nixpkgs.nixlore.dev>
In-Reply-To: <64931.rc306513916@nixpkgs.nixlore.dev>
References: <64931@nixpkgs.nixlore.dev> <64931.rc306513916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64931#discussion_r306528356
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix b/pkgs/applications/networking/instant-messengers/wire-desktop/default.nix
> @@ -1,103 +1,135 @@
> [...]
> -    comment = "Secure messenger for everyone";
> -    desktopName = "Wire Desktop";
> -    genericName = "Secure messenger";
> -    categories = "Network;InstantMessaging;Chat;VideoConference";
> +  linux = stdenv.mkDerivation rec {
> +    inherit pname version meta;
> +
> +    platforms = [ "x86_64-linux" ];

Well for those, it's just done for ease of manual maintainability. I don't expect to ever have to change this.
