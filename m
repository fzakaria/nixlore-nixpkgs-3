From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pantheon: init at 5.0
Date: Thu, 18 Oct 2018 22:09:18 +0000
Message-ID: <48637.rc226481761@nixpkgs.nixlore.dev>
In-Reply-To: <48637@nixpkgs.nixlore.dev>
References: <48637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48637#discussion_r226481761
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/elementary/wingpanel-indicators/keyboard/default.nix b/pkgs/desktops/elementary/wingpanel-indicators/keyboard/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    gtk3
> +    libgee
> +    wingpanel
> +  ];
> +
> +  patches = [
> +    (substituteAll {
> +      src = ./xkb.patch;

Why not just use single `fix-paths.patch`? I find it more practical but feel free to keep it separate if you like it better.
