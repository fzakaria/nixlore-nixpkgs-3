From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linuxPackages.nvidiaPackages: move the driver derivation into binaries.nix, find nvidia-settings data via XDG
Date: Sun, 18 Oct 2026 13:41:04 +0000
Message-ID: <519313.rc4307241713@nixpkgs.nixlore.dev>
In-Reply-To: <519313.patch.f312967b4e89@nixpkgs.nixlore.dev>
References: <519313@nixpkgs.nixlore.dev> <519313.patch.f312967b4e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519313#discussion_r4307241713
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261018134104.J4qcMBNiUW0acnfw8nkdRaVphAL2KG_CojR76p2dWy8@z>

> diff --git a/maintainers/scripts/nvidia-source-hashes/default.nix b/maintainers/scripts/nvidia-source-hashes/default.nix
> @@ -0,0 +1,286 @@
> [...]
> +              )
> +            else if lib.isAttrs value then
> +              lib.concatMap (name: walk inPassthru (path ++ [ name ]) value.${name}) (builtins.attrNames value)
> +            else
> +              [ ]
> +          );
> +        in
> +        if step.success then step.value else [ ];

Returning [] on evaluation failure silently skips the affected subtree and might leave some sources unverified. Is there a way to report these failures or distinguish them from unsupported packages?
