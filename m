From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:25:30 +0000
Message-ID: <587941.rc4652222949@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652222949
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121112530.oEfV07hwvd10nDhObt7Am_qOWrzSWamL7NrE0aIkzmE@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    inherit (finalAttrs) src;
> +    hash = "sha256-FhQS3SNK31NFf4UuVMXcaEbt6ZL4K/S9fi3/khPENJI=";
> +  };
> +
> +  bridgeDeps = fetchNpmDeps {
> +    name = "rhine-music-bridge-npm-deps";
> +    inherit (finalAttrs) src;
> +    sourceRoot = "source/MusicBridge";

Avoid hardcoding `"source/..."`; `fetchFromGitHub` exposes `src.name`:

```suggestion
    sourceRoot = "${finalAttrs.src.name}/MusicBridge";
```
