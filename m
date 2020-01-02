From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor: init at 1.3
Date: Thu, 02 Jan 2020 23:50:53 +0000
Message-ID: <73815.rc362672001@nixpkgs.nixlore.dev>
In-Reply-To: <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
References: <73815@nixpkgs.nixlore.dev> <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73815#discussion_r362672001
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenmonitor/default.nix b/pkgs/os-specific/linux/zenmonitor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "10pgw2i8gn8grg6gg43kcipj11lipnd9fyw31jnwrzgwyv4z0w0w";
> +  };
> +
> +  buildInputs = [ gtk3 ];
> +  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
> +
> +  installPhase = ''

Add TODO comment to use default installPhase in the next release > 1.2:

https://github.com/ocerman/zenmonitor/commit/600680d3ec25de8e6a7816447577ff3c2a5e185d
