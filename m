From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Autorecon: init at 0-unstable-2025-11-16
Date: Sat, 29 Aug 2026 09:09:09 +0000
Message-ID: <525356.rc3886118265@nixpkgs.nixlore.dev>
In-Reply-To: <525356.patch.561a3f3c211d@nixpkgs.nixlore.dev>
References: <525356@nixpkgs.nixlore.dev> <525356.patch.561a3f3c211d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525356#discussion_r3886118265
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260829090909.GqVep5IFXBKcNvxt8hLm_UtJgixKT_7-rm09KMpe4e8@z>

> diff --git a/pkgs/by-name/au/autorecon/package.nix b/pkgs/by-name/au/autorecon/package.nix
> @@ -0,0 +1,98 @@
> [...]
> +          smbmap
> +          sslscan
> +          redis
> +          smbclient-ng
> +          net-snmp
> +        ]
> +      }
> +  '';

The program is currently being double wrapped. I believe listing these in `propagatedBuildInputs` should make the inner python wrapper automatically pick them up and put them into `$PATH`.
