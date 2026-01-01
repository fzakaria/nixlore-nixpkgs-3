From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 01 Jan 2026 18:31:11 +0000
Message-ID: <475318.rc2656539329@nixpkgs.nixlore.dev>
In-Reply-To: <475318.rc2656531349@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev> <475318.rc2656531349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#discussion_r2656539329
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260101183111.JFJDasR8iy0o8wV2wc8zNO3-IiSiJzldaZL0WXLVq-I@z>

> diff --git a/pkgs/by-name/wa/waterfox-unwrapped/package.nix b/pkgs/by-name/wa/waterfox-unwrapped/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +      aurelivia
> +      ethancedwards8 # Darwin
> +      hythera
> +    ];
> +    maxSilent = 14400; # 4h, double the default of 7200s (c.f. #129212, #129115)
> +    platforms = lib.platforms.unix;
> +  };
> +  tests = { inherit (nixosTests) librewolf; };

I just copied the tests from `librewolf`. I though I had changed it. Turns out I didn't. Thanks!
