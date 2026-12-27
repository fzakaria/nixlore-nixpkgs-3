From: "YordiLorenzo" <YordiLorenzo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hbkit: init at 0.5.4
Date: Sun, 27 Dec 2026 19:06:40 +0000
Message-ID: <550225.rc5067983482@nixpkgs.nixlore.dev>
In-Reply-To: <550225.rc4769371395@nixpkgs.nixlore.dev>
References: <550225@nixpkgs.nixlore.dev> <550225.rc4769371395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550225#discussion_r5067983482
X-GitHub-Login: YordiLorenzo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hb/hbkit/package.nix b/pkgs/by-name/hb/hbkit/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  # library search path here, so point it straight at the store path.
> +  liblz4 = "${lz4.lib}/lib/liblz4${stdenv.hostPlatform.extensions.sharedLibrary}";
> +in
> +python3Packages.buildPythonApplication (finalAttrs: {
> +  pname = "hbkit";
> +  version = "0.5.3";
> +  pyproject = true;
> +  __structuredAttrs = true;

Removed, and moved to 0.5.4 while at it.
