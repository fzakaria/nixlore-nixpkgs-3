From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbstrap: init at 0.36
Date: Sun, 16 Aug 2026 17:20:00 +0000
Message-ID: <551905.rc3792325396@nixpkgs.nixlore.dev>
In-Reply-To: <551905.patch.755efe83b584@nixpkgs.nixlore.dev>
References: <551905@nixpkgs.nixlore.dev> <551905.patch.755efe83b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551905#discussion_r3792325396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816172000.3yHnzQrHttlv3OGqU8BJdnvuROMvzbXwYXPIWRiTIhA@z>

> diff --git a/pkgs/by-name/xb/xbstrap/package.nix b/pkgs/by-name/xb/xbstrap/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +  src = fetchPypi {
> +    inherit (finalAttrs) pname version;
> +    hash = "sha256-k+V+5VEP86Nd99MK9G5zo++B7IFZ2vho3mGCUhKr3GQ=";
> +  };
> +
> +  patches = [
> +    ./0001-Use-nixpkgs-y4.patch
> +  ];

We can easily do this with substituteInPlace
