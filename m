From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-tools: set setup-hook for plugins; sdformat: init at 16.1.0
Date: Sat, 19 Dec 2026 19:06:42 +0000
Message-ID: <432526.rc4989490200@nixpkgs.nixlore.dev>
In-Reply-To: <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
References: <432526@nixpkgs.nixlore.dev> <432526.patch.84421d75954c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432526#discussion_r4989490200
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219190642.S4wjcsHL20-hFQ_m1auI5HwMmIzEN4mzcVbTc0uodP0@z>

> diff --git a/pkgs/by-name/sd/sdformat/package.nix b/pkgs/by-name/sd/sdformat/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  ];
> +
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = "sdformat";
> +    };
> +    tests.gz-plugin = gz-tools.passthru.testPlugin finalAttrs.finalPackage "sdf";
> +

Nitpick:

```suggestion
```
