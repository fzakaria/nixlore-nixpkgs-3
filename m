From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] worker: init at 3.8.5
Date: Sun, 12 Feb 2017 22:06:51 +0000
Message-ID: <22716.rc100706008@nixpkgs.nixlore.dev>
In-Reply-To: <22716.patch.836ab672a89c@nixpkgs.nixlore.dev>
References: <22716@nixpkgs.nixlore.dev> <22716.patch.836ab672a89c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22716#discussion_r100706008
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/worker/default.nix b/pkgs/applications/misc/worker/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +buildInputs = with pkgs; [ xorg.libX11 ];
> +
> +meta = with stdenv.lib; {
> +  description = "a two-pane file manager with advanced file manipulation features";
> +  homepage = "http://www.boomerangsworld.de/cms/worker/index.html";
> +  licenses = license.gpl2;
> +  maintainers = [ maintainers.ndowens ];

You have to add an entry to [lib/maintainers.nix](https://github.com/NixOS/nixpkgs/blob/master/lib/maintainers.nix)
