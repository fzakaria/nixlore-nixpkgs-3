From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 01 Jan 2026 18:18:45 +0000
Message-ID: <475318.rc2656533208@nixpkgs.nixlore.dev>
In-Reply-To: <475318.patch.a15169c113e9@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev> <475318.patch.a15169c113e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#discussion_r2656533208
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260101181845.9JxO41aJAuyyTkZf4DO0GSyTQRyj2WMKBqWg7T_eupM@z>

> diff --git a/pkgs/by-name/wa/waterfox-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-unwrapped/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  nix-update-script,
> +  stdenv,
> +}:
> +buildMozillaMach rec {
> +  pname = "waterfox";
> +  version = "6.6.7";
> +  applicationName = "Waterfox";
> +  binaryName = pname;

not sure what convention is in buildMozillaMach but hardcoding is preferred to using pname in other parts of nixpkgs
```suggestion
  binaryName = "waterfox";
```
