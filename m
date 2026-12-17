From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adguardhome: 1.0.0 -> 1.0.2
Date: Thu, 17 Dec 2026 11:43:53 +0000
Message-ID: <598387.rc4961586390@nixpkgs.nixlore.dev>
In-Reply-To: <598387.rc4961446575@nixpkgs.nixlore.dev>
References: <598387@nixpkgs.nixlore.dev> <598387.rc4961446575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598387#discussion_r4961586390
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217114353.j1IH-bz5p4o9z1jAu6H90yb5cZmJ8wIsqxESnUHRZqQ@z>

> diff --git a/pkgs/by-name/ad/adguardhome/package.nix b/pkgs/by-name/ad/adguardhome/package.nix
> @@ -59,7 +59,7 @@ buildGoModule (finalAttrs: {
>  
>    passthru = {
>      updateScript = ./update.sh;
> -    schema_version = 34;
> +    schema_version = 35;

Actually, I found it https://github.com/AdguardTeam/AdGuardHome/commit/b15e15d01542c7ab86041ced22d0b15673148083 - they missed adding it to the changelog

What changed?
- `dns.hostsfile_enabled` now defaults to `false`;
- `clients.runtime_sources.hosts` now defaults to `false`.
