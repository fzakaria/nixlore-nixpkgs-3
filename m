From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchPnpmCache: init
Date: Tue, 16 Jun 2026 13:52:50 +0000
Message-ID: <531657.rc3421276869@nixpkgs.nixlore.dev>
In-Reply-To: <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
References: <531657@nixpkgs.nixlore.dev> <531657.patch.03bee63463c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531657#discussion_r3421276869
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260616135250.-uFJyRvwAuG4fSpA4o_Xu8mV839wh8F8lNdCx-rN8eg@z>

> diff --git a/pkgs/build-support/node/fetch-pnpm-cache/default.nix b/pkgs/build-support/node/fetch-pnpm-cache/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    substitutions = {
> +      npmArch = stdenvNoCC.targetPlatform.node.arch;
> +      npmPlatform = stdenvNoCC.targetPlatform.node.platform;
> +    };
> +
> +    __structuredAttrs = true;
> +
> +    meta.license = lib.licenses.mit;

Should also add yourself to maintainer so you get reviewer assignments for this.
