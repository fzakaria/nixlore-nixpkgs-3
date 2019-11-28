From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] feat: add cinnamon
Date: Thu, 28 Nov 2019 21:45:19 +0000
Message-ID: <74242.rc351931623@nixpkgs.nixlore.dev>
In-Reply-To: <74242.rc351931504@nixpkgs.nixlore.dev>
References: <74242@nixpkgs.nixlore.dev> <74242.rc351931504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74242#discussion_r351931623
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/nemo/default.nix b/pkgs/desktops/cinnamon/nemo/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "0sskq0rssxvna937md446x1489hkhxys1zq03hvl8asjqa259w2q";
> +  };
> +
> +  patches = [ ./0001-patch-datadir.patch ];
> +
> +  preInstallPhases = "exportDestdir";
> +
> +  exportDestdir = "export DESTDIR=$out";

It's used in an if statement to determine whether or not update-mimedb should be run by some script. Should I add a comment or add a patch?
