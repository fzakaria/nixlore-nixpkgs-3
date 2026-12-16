From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 16:28:43 +0000
Message-ID: <598685.rc4949366344@nixpkgs.nixlore.dev>
In-Reply-To: <598685.rc4948115637@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.rc4948115637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4949366344
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216162843.KBW4ffzIvDMeGcwT3vd7dGl1BNEtJnSPvdcetluNi50@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  preBuild = ''
> +    cp -r ${finalAttrs.ui} ui/build
> +    chmod -R u+w ui/build
> +  '';
> +
> +  # The desktop (Wails) build is macOS-only; the default build is the web app.
> +  subPackages = [ "." ];

please remove `subPackages = ["."];` and try to build it again. If it doesn't work, my bad
