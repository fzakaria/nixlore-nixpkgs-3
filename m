From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:08:43 +0000
Message-ID: <565378.rc4115638778@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.09fd31d397f5@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.09fd31d397f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115638778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140843.0YsLRSbdFhMgI_A8NjzHPAvK90rkDCBXvNmMNJb1Fes@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +
> +    kvDiskDir = lib.mkOption {
> +      description = ''
> +        Directory for KV cache disk offloading (persists across restarts).
> +
> +        With the default dynamic user, this must be a subdirectory of
> +        `/var/lib/ds4` (created automatically); a `user`/`group` must be set to
> +        use an arbitrary path.

This can be simplified by just removing DynamicUser
