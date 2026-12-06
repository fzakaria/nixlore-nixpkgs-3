From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Sun, 06 Dec 2026 10:39:00 +0000
Message-ID: <595228.rc4816357471@nixpkgs.nixlore.dev>
In-Reply-To: <595228.patch.8543b2083184@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev> <595228.patch.8543b2083184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#discussion_r4816357471
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261206103900.Y_cmL9vPGccV5JJ4abSNzPYeDHmiVqUPcNPwaAVAkOI@z>

> diff --git a/pkgs/by-name/fa/fastrpc/package.nix b/pkgs/by-name/fa/fastrpc/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Qualcomm FastRPC libraries, DSP RPC daemons, and tools for Hexagon DSPs";
> +    homepage = "https://github.com/qualcomm/fastrpc";
> +    changelog = "https://github.com/qualcomm/fastrpc/releases/tag/v${finalAttrs.version}";

`changelog = "https://github.com/qualcomm/fastrpc/releases/tag/${finalAttrs.src.tag}";`
