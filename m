From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:25 +0000
Message-ID: <543514.rc4735857451@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857451
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065625.Uo88gSxNXssDIO63VOOVFiWvIHCjaanE6vC3wMgAOIE@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +          MemoryDenyWriteExecute = true;
> +          UMask = "0077";
> +          SystemCallFilter = [
> +            "@system-service"
> +            "~@privileged"
> +          ];
> +          AmbientCapabilities = lib.optional needPerm "CAP_NET_BIND_SERVICE";
> +          CapabilityBoundingSet = lib.optional needPerm "CAP_NET_BIND_SERVICE";

When `!needPerm`, `lib.optional false ...` evaluates to `[ ]`, which omits `CapabilityBoundingSet` rather than clearing it. Use `[ "" ]` to actually drop all capabilities:

```suggestion
          AmbientCapabilities = lib.optional needPerm "CAP_NET_BIND_SERVICE";
          CapabilityBoundingSet = if needPerm then [ "CAP_NET_BIND_SERVICE" ] else [ "" ];
```

nit: we can also tighten hardening slightly with `StateDirectoryMode = "0700"`, `RuntimeDirectoryMode = "0700"`, `LockPersonality = true`, `ProtectKernelTunables = true`, `RestrictNamespaces = true`, `RestrictRealtime = true`, `SystemCallArchitectures = "native"`, and `"~@resources"` in `SystemCallFilter`.
