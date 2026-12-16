From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zasper: init at 2.3.1
Date: Wed, 16 Dec 2026 15:03:35 +0000
Message-ID: <598685.rc4948021349@nixpkgs.nixlore.dev>
In-Reply-To: <598685.patch.89f666a0c3d9@nixpkgs.nixlore.dev>
References: <598685@nixpkgs.nixlore.dev> <598685.patch.89f666a0c3d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598685#discussion_r4948021349
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216150335.RDv7GTHulgmmjIOxsl7e-18KGT_rzDJp1KvBW6XUeu4@z>

> diff --git a/pkgs/by-name/za/zasper/package.nix b/pkgs/by-name/za/zasper/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ui = buildNpmPackage {
> +    pname = "${finalAttrs.pname}-ui";
> +    inherit (finalAttrs) version src;
> +    sourceRoot = "${finalAttrs.src.name}/ui";
> +
> +    __structuredAttrs = true;
> +    nodejs = nodejs_22;
> +    npmDepsHash = "sha256-oUod24CF7K9A8CYSF6VaCiRGZqWxVNG6fDjV6UNzEeY=";

```suggestion
    __structuredAttrs = true;
    
    strictDeps = true;
    
    nodejs = nodejs_22;
    
    npmDepsHash = "sha256-oUod24CF7K9A8CYSF6VaCiRGZqWxVNG6fDjV6UNzEeY=";
```
