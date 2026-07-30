From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Thu, 30 Jul 2026 03:19:35 +0000
Message-ID: <525356.rc3679694531@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.67a3cf69fd02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3679694531
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260730031935.jD9_G6E_nwD0uFmRJnGEUzpUJOeShR8D-Y2pIJ3nE_4@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +# oracle-scanner
> +# redis-tools
> +# smbclient smbclient-ng?
> +# snmpwalk
> +# svwar
> +# tnscmd10g
> +
> +python3Packages.buildPythonPackage (finalAttrs: {

```suggestion
python3Packages.buildPythonApplication (finalAttrs: {
```

Unless the package is usable as a library, in which case it should probably be added to `pkgs/development/python-modules`
