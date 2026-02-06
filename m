From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 05:45:56 +0000
Message-ID: <487497.rc2772410928@nixpkgs.nixlore.dev>
In-Reply-To: <487497.patch.17cc9898e82b@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.patch.17cc9898e82b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r2772410928
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206054556.wPqtJOCLTpBFjMxp0mz4G0BqBIMFwitd3R5X5vZeGgE@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -90,6 +110,12 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  # We need to make sure this is in RUNPATH so cryptsetup can
> +  # can dlopen() the token libraries

"can can" though it's not a blocker for merge (and was my typo)
