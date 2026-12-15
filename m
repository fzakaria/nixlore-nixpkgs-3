From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nmcli-hotspot: init at 0.1.1
Date: Tue, 15 Dec 2026 13:06:49 +0000
Message-ID: <602723.rc4929857832@nixpkgs.nixlore.dev>
In-Reply-To: <602723.patch.ace8e370c296@nixpkgs.nixlore.dev>
References: <602723@nixpkgs.nixlore.dev> <602723.patch.ace8e370c296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602723#discussion_r4929857832
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215130649.J65496Mw8NZy2Nv_lq8dL4_BMxhOsryvXp7dqGS8rb8@z>

> diff --git a/pkgs/by-name/nm/nmcli-hotspot/package.nix b/pkgs/by-name/nm/nmcli-hotspot/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  iw,
> +  iproute2,
> +  networkmanager,
> +  iptables,
> +  procps,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {

suggestion: please add `strictDeps = true;` and `__structuredAttrs = true;` to the derivation, see [NPV-164](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-164) and [NPV-166](https://github.com/NixOS/nixpkgs-vet/wiki/NPV-166) for new packages.

```suggestion
stdenv.mkDerivation (finalAttrs: {
  strictDeps = true;
  __structuredAttrs = true;
```
