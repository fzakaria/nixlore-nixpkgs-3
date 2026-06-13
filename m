From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 22:38:35 +0000
Message-ID: <513364.rc3408705429@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408674664@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408674664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408705429
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613223835.UUPtn9rlo7LzFo-l_V7W40PVibxi6XqetKCAiCtunMw@z>

> diff --git a/nixos/modules/programs/linuxcnc.nix b/nixos/modules/programs/linuxcnc.nix
> @@ -0,0 +1,50 @@
> [...]
> +      // {
> +        apply = p: p.override { enableSetuidWrapperRedirection = true; };
> +      };
> +
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    # create wrapper with setuid bit set

You don't like comments documenting things which could be derived from reading further documentation, do you?
