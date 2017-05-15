From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] diary: init at 0.3
Date: Mon, 15 May 2017 05:25:46 +0000
Message-ID: <25783.rc116412441@nixpkgs.nixlore.dev>
In-Reply-To: <25783.patch.46398d5e0f70@nixpkgs.nixlore.dev>
References: <25783@nixpkgs.nixlore.dev> <25783.patch.46398d5e0f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25783#discussion_r116412441
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/diary/default.nix b/pkgs/applications/misc/diary/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    repo = "diary";
> +    rev = "v${version}";
> +    sha256 = "0sda8hrnhs7zvl10iri6srllcimi719yvzn22g9jmiryi9sllay6";
> +  };
> +
> +  buildInputs = [ ncurses readline ];
> +
> +  installPhase = ''

Please move the creation of the directories into `preInstalledPhase` and pass `PREFIX=$out` via `installFlags`.
