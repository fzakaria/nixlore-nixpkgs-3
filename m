From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3lock-pixeled: init at 1.1.0
Date: Mon, 15 May 2017 14:05:53 +0000
Message-ID: <25761.rc116499355@nixpkgs.nixlore.dev>
In-Reply-To: <25761.patch.1deb1a30c881@nixpkgs.nixlore.dev>
References: <25761@nixpkgs.nixlore.dev> <25761.patch.1deb1a30c881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25761#discussion_r116499355
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/i3lock-pixeled/default.nix b/pkgs/misc/screensavers/i3lock-pixeled/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchurl {
> +    url = "https://github.com/Ma27/i3lock-pixeled/archive/${version}.tar.gz";
> +    sha256 = "046qbx4qvcc66h53h4mm9pyjj9gjc6dzy38a0f0jc5a84xbivh7k";
> +  };
> +
> +  buildInputs = with pkgs; [ i3lock imagemagick scrot playerctl ];

I think that `buildInputs` should be renamed `propagatedBuildInputs` since all those programs are required at run-time and not present otherwise.
