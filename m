From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 16:32:14 +0000
Message-ID: <598685.rc4949420288@nixpkgs.nixlore.dev>
In-Reply-To: <598685.patch.707b6f7e2278@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.patch.707b6f7e2278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4949420288
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216163214.PRoplwCgCX52hi-OyHQR7zlwAuxu39l__PQbdGtKyIQ@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  ldflags = [
> +    "-s"
> +    "-X main.version=${finalAttrs.version}"
> +    "-X main.installMethod=nix"
> +  ];
> +
> +  doInstallCheck = true;

please add `doCheck = true` too. I've overseen it the last time. Or ist the framework default? I don't know in this case.
