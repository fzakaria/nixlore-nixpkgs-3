From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] SWT reproducibility
Date: Sun, 06 Jun 2021 00:10:11 +0000
Message-ID: <59999.rc646051554@nixpkgs.nixlore.dev>
In-Reply-To: <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
References: <59999@nixpkgs.nixlore.dev> <59999.patch.076a4b662cd7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59999#discussion_r646051554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/java/swt/default.nix b/pkgs/development/libraries/java/swt/default.nix
> @@ -1,73 +1,124 @@
> [...]
>    # Alas, the Eclipse Project apparently doesn't produce source-only
>    # releases of SWT.  So we just grab a binary release and extract
>    # "src.zip" from that.
> -  src = fetchurl {
> -    url = "http://archive.eclipse.org/eclipse/downloads/drops4/R-${fullVersion}/${pname}-${version}-${metadata.platform}.zip";
> +  src = fetchzip {
> +    url = "http://archive.eclipse.org/eclipse/downloads/drops4/" +
> +      "R-${fullVersion}/${pname}-${version}-${metadata.platform}.zip";

```suggestion
    url = "https://archive.eclipse.org/eclipse/downloads/drops4/R-${fullVersion}/${pname}-${version}-${metadata.platform}.zip";
```
