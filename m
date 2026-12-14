From: "jorritvanderheide" <jorritvanderheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy-sh: restart on failure, bind capability only when needed
Date: Mon, 14 Dec 2026 07:13:37 +0000
Message-ID: <579553.rc4909451369@nixpkgs.nixlore.dev>
In-Reply-To: <579553.rc4515003759@nixpkgs.nixlore.dev>
References: <579553@nixpkgs.nixlore.dev> <579553.rc4515003759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579553#discussion_r4909451369
X-GitHub-Login: jorritvanderheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
> @@ -99,6 +99,23 @@ in
> [...]
> +        ]
> +      );
> +      isPrivileged =
> +        address:
> +        let
> +          port = if lib.isString address then builtins.match ".*:([0-9]+)" address else null;
> +        in
> +        port == null || lib.toInt (lib.head port) < 1024;

Thanks for the review! An unset `smtp-server-listen` was already filtered out before the port check (ntfy only starts the SMTP listener when it's set), so that case didn't grant the capability. Looking into it turned up real gaps though: `listen-http` can be a comma-separated list (only the last port was checked), `metrics-listen-http`, `profile-listen-http` and `experimental-cluster-listen` weren't considered, and an `environmentFile` can override listen addresses. All of those are handled now.
