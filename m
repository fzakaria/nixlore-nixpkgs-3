From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fireperf: init at 0.4.0
Date: Thu, 26 Nov 2026 00:31:14 +0000
Message-ID: <593361.rc4702525675@nixpkgs.nixlore.dev>
In-Reply-To: <593361.patch.b6f7a762fe95@nixpkgs.nixlore.dev>
References: <593361@nixpkgs.nixlore.dev> <593361.patch.b6f7a762fe95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593361#discussion_r4702525675
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126003114.PGBBNSqfiZoNpgGYBkNXmUvkELEidKanaVGb9ZzqjD4@z>

> diff --git a/pkgs/by-name/fi/fireperf/package.nix b/pkgs/by-name/fi/fireperf/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  libxslt,
> +  autoreconfHook,
> +  docbook-xsl-ns,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "fireperf";
> +  version = "0.3.0";
> +

```suggestion

  strictDeps = true;
  __structuredAttrs = true;

```
We try to add these to *all* new (and *most* old) packages.  If you're interested in what they do, check out the documentation for [`strictDeps`](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-strictDeps) and [`__structuredAttrs`](https://nixos.org/manual/nixpkgs/stable/#var-stdenv-__structuredAttrs), but it's enough to know that they're good to have when you can.
