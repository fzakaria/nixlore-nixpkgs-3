From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxcnc: module init
Date: Sat, 13 Jun 2026 23:09:46 +0000
Message-ID: <513364.rc3408735663@nixpkgs.nixlore.dev>
In-Reply-To: <513364.rc3408665360@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.rc3408665360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408735663
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613230946._KMt0TX2VNAbRtQwIsqt__MgD5AQjpaNBiNWTnL1pD0@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +      python = pythonEnv;
> +    }
> +  );
> +in
> +stdenv.mkDerivation (finalAttrs: {
> +  __structuredAttrs = true;
> +  hardeningDisable = [ "all" ];
> +  enableParalellBuilding = true;

Did so, and discovered   `enableParalellBuilding = true;` was set twice :laughing:
