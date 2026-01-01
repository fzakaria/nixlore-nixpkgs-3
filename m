From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 01 Jan 2026 18:14:22 +0000
Message-ID: <475318.rc2656531349@nixpkgs.nixlore.dev>
In-Reply-To: <475318.patch.a15169c113e9@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev> <475318.patch.a15169c113e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#discussion_r2656531349
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260101181422.5yg_22hUGc3pQCIZ2otqEi3lK2B-5Qt1TpFIccBQDQM@z>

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

```suggestion
  tests = { inherit (nixosTests) waterfox; };
```
should this be waterfox? since you added the test in https://github.com/NixOS/nixpkgs/pull/475318/changes/0c70568ddd9178af404401c00850cc2714f27f0c
