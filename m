From: "nathyong" <nathyong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helix-cli: init at 2018.1.1705517
Date: Wed, 17 Oct 2018 23:38:30 +0000
Message-ID: <48091.rc226128425@nixpkgs.nixlore.dev>
In-Reply-To: <48091.rc224951820@nixpkgs.nixlore.dev>
References: <48091@nixpkgs.nixlore.dev> <48091.rc224951820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48091#discussion_r226128425
X-GitHub-Login: nathyong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/helix-cli/default.nix b/pkgs/applications/version-management/helix-cli/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildCommand = ''
> +    mkdir -p $out/bin/
> +    cp $src $out/bin/p4
> +    chmod +x $out/bin/p4
> +
> +    chmod +w $out/bin/p4
> +
> +    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \

@lheckemann I've run `nix-build -A helix-cli` from my copy of `nixpkgs` which succeeds, for some reason. The binary also works too. But I'll change it to `--set-interpreter`.

@nlewo yes, I'd forgotten about the `install` command. I've tried running `patchelf` directly on `$src` during `installPhase` but it still reports "open: Permission denied". Will incorporate your suggestions though, thanks.
