From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypipe: init at 0.6.1
Date: Fri, 30 Aug 2019 10:31:10 +0000
Message-ID: <67713.rc319454113@nixpkgs.nixlore.dev>
In-Reply-To: <67713.patch.9a897d4b1167@nixpkgs.nixlore.dev>
References: <67713@nixpkgs.nixlore.dev> <67713.patch.9a897d4b1167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67713#discussion_r319454113
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/waypipe/default.nix b/pkgs/applications/networking/remote/waypipe/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  mesonFlags = [ "-Dwerror=false" ]; # TODO: Report warnings upstream
> +
> +  meta = with stdenv.lib; {
> +    description = "Network transparency with Wayland";

This really is a minor detail but this description just states some goal but doesn't actually capture what this package is about? How about something more like

> network proxy for wayland client applications

WDYT?
