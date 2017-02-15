From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QOwnNotes: init at 17.03.08
Date: Wed, 15 Feb 2017 18:53:40 +0000
Message-ID: <22836.rc101353850@nixpkgs.nixlore.dev>
In-Reply-To: <22836.patch.613090c8ddd2@nixpkgs.nixlore.dev>
References: <22836@nixpkgs.nixlore.dev> <22836.patch.613090c8ddd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22836#discussion_r101353850
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qownnotes/default.nix b/pkgs/applications/misc/qownnotes/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    rev = "refs/tags/linux-b2804-185423";
> +    url = "https://github.com/pbek/QOwnNotes";
> +    sha256 = "0fknc6ajnzcdsmxd9q15i23v2lbpcp3scgq51izclkg8yd9i9lys";
> +  };
> +
> +  buildInputs = [ qt5.qtbase qt5.qtmultimedia qt5.qtscript ];
> +
> +  configurePhase = ''

Please add `qmakeHook` to your `buildInputs` and remove the custom configure phase.
