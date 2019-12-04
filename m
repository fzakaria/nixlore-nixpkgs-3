From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor: init at 1.3
Date: Wed, 04 Dec 2019 18:39:34 +0000
Message-ID: <73815.rc353914866@nixpkgs.nixlore.dev>
In-Reply-To: <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
References: <73815@nixpkgs.nixlore.dev> <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73815#discussion_r353914866
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenmonitor/default.nix b/pkgs/os-specific/linux/zenmonitor/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "10pgw2i8gn8grg6gg43kcipj11lipnd9fyw31jnwrzgwyv4z0w0w";
> +  };
> +
> +  buildInputs = [ gtk3 ];
> +  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
> +
> +  installPhase = ''
> +    binDir="$out/bin"

Can be simplified to `install zenmonitor -Dt $out/bin`
