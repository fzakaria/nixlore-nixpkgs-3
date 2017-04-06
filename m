From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cups-toshiba-estudio: init at 7.51
Date: Thu, 06 Apr 2017 13:14:28 +0000
Message-ID: <24676.rc110157579@nixpkgs.nixlore.dev>
In-Reply-To: <24676.patch.29673bf8ee31@nixpkgs.nixlore.dev>
References: <24676@nixpkgs.nixlore.dev> <24676.patch.29673bf8ee31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24676#discussion_r110157579
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/estudio/default.nix b/pkgs/misc/cups/drivers/estudio/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +
> +  buildInputs = [ perl ];
> +
> +  phases = [ "unpackPhase"
> +             "preInstall"
> +             "installPhase" ];
> +
> +  preInstall = ''

can you call this the configurePhase or patchPhase? pre-phases are supposed to be called from the phase itself
