From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: init at 0.2
Date: Sat, 28 Dec 2019 09:09:28 +0000
Message-ID: <76185.rc361785508@nixpkgs.nixlore.dev>
In-Reply-To: <76185.rc361369276@nixpkgs.nixlore.dev>
References: <76185@nixpkgs.nixlore.dev> <76185.rc361369276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76185#discussion_r361785508
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  makeFlags = "BUILD=RELEASE";
> +  enableParallelBuilding = true;
> +  nativeBuildInputs = [ gitMinimal ];
> +  buildInputs = [ libusb ];
> +
> +  installPhase = ''

Since the author surely won't fix this in 0.2, I have added the hooks for now.
