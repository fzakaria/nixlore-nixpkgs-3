From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcstar: init at 1.7.2 + perl package dependencies
Date: Mon, 13 Jul 2020 14:19:00 +0000
Message-ID: <83021.rc453683934@nixpkgs.nixlore.dev>
In-Reply-To: <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
References: <83021@nixpkgs.nixlore.dev> <83021.patch.e672a6511276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83021#discussion_r453683934
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gcstar/default.nix b/pkgs/applications/misc/gcstar/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    cd gcstar
> +
> +    perl install --text --prefix=$out
> +
> +    # Setting up the desktop item.
> +    mkdir -p $out/share/applications
> +    mkdir -p $out/share/pixmaps
> +    cp share/applications/$pname.desktop $out/share/applications/$pname.desktop

Is not that installed by default? https://gitlab.com/Kerenoc/GCstar/-/blob/dde0f1fbcc3c5b6bd68307ed2c3af0d68ea24bdf/gcstar/install#L182
