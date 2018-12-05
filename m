From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: simplify dataDir management, tweaks
Date: Wed, 05 Dec 2018 01:49:51 +0000
Message-ID: <51535.rc238906398@nixpkgs.nixlore.dev>
In-Reply-To: <51535.patch.cd6b33ba853d@nixpkgs.nixlore.dev>
References: <51535@nixpkgs.nixlore.dev> <51535.patch.cd6b33ba853d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51535#discussion_r238906398
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -140,9 +139,11 @@ in
>            data for SQL queries.
> 
>            This can be a percentage, expressed with a fraction sign or as a
> -          decimal-point number, or any bytes-based unit. For example, "25%",
> -          "0.25" both represent 25% of the available system memory. The values
> -          "1000000000" and "1GB" both represent 1 gigabyte of memory.
> +          decimal-point number, or any bytes-based unit. For example,
> +          <literal>"25%"</literal>, <literal>"0.25"</literal> both represent

Hm, maybe remove the double quotes as well, as `<literal/>` are already formatted in a different way in the manual.
