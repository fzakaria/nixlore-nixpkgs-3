From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radiance: init at 2.13.0
Date: Mon, 28 Dec 2026 05:52:18 +0000
Message-ID: <606316.rc5070779354@nixpkgs.nixlore.dev>
In-Reply-To: <606316.rc5037444959@nixpkgs.nixlore.dev>
References: <606316@nixpkgs.nixlore.dev> <606316.rc5037444959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606316#discussion_r5070779354
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radiance/package.nix b/pkgs/by-name/ra/radiance/package.nix
> @@ -0,0 +1,95 @@
> [...]
> +  ctestFlags = [
> +    "-L"
> +    "^fast$"
> +    "--no-tests=error"
> +  ];
> +
> +  disabledTests = [
> +    # Hardware dependent tests?

https://github.com/Wulfsta/nixpkgs/blob/59f499012e1aaea62669b626e3dff84d0458960e/pkgs/development/rocm-modules/7/clr/default.nix#L277 has a pattern for tests that need access to hardware. Builders won't run them so it's a judgement call if you think it's useful to have access to running them manually.
