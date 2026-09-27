From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:08:21 +0000
Message-ID: <565378.rc4115637745@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115637745
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140821.2-LYh5K0Wf75ZV4s_UcAu8ag-YBJQU-cMLEYA3zduGg@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +      type = lib.types.nullOr lib.types.int;
> +    };
> +
> +    batchSize = lib.mkOption {
> +      description = "Token batch size for prompt processing.";
> +      default = null;
> +      example = 512;
> +      type = lib.types.nullOr lib.types.int;

Also ints.positive
