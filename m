From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waypipe: init at 0.6.1
Date: Fri, 30 Aug 2019 21:07:17 +0000
Message-ID: <67713.rc319675264@nixpkgs.nixlore.dev>
In-Reply-To: <67713.rc319454113@nixpkgs.nixlore.dev>
References: <67713@nixpkgs.nixlore.dev> <67713.rc319454113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67713#discussion_r319675264
X-GitHub-Login: primeos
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

Good idea, thanks :) While we're at it I've als added a `longDescription` from the README. 

Additionally I've added `-unstable` to `pname`. It is usable but results vary depending on the application and upstream notes that a lot of things might change / it's in early development.
