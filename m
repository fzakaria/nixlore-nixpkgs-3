From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Surf display kiosk session
Date: Mon, 05 Aug 2019 09:17:02 +0000
Message-ID: <65860.rc310509797@nixpkgs.nixlore.dev>
In-Reply-To: <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
References: <65860@nixpkgs.nixlore.dev> <65860.patch.792da0c4d4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65860#discussion_r310509797
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/surf-display.nix b/nixos/modules/services/x11/desktop-managers/surf-display.nix
> @@ -0,0 +1,125 @@
> [...]
> +          # Configure individual display screens with host specific parameters:
> +          DISPLAYS['display-host-0']="www_uri=https://www.displayserver.comany.net/display-1/index.html"
> +          DISPLAYS['display-host-1']="www_uri=https://www.displayserver.comany.net/display-2/index.html"
> +          DISPLAYS['display-host-2']="www_uri=https://www.displayserver.comany.net/display-3/index.html|res=1920x1280"
> +          DISPLAYS['display-host-3']="www_uri=https://www.displayserver.comany.net/display-4/index.html"|res=1280x1024"
> +          DISPLAYS['display-host-local-file']="www_uri=file:///usr/share/doc/surf-display/empty-page.html"
> +        '';
> +        description = "Extra config to append to the config.";

instead of "the config" can you use file file name in `<literal></literal>` ?
