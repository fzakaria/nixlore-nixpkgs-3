From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: simplify dataDir management, tweaks
Date: Wed, 05 Dec 2018 02:02:50 +0000
Message-ID: <51535.rc238908422@nixpkgs.nixlore.dev>
In-Reply-To: <51535.rc238906398@nixpkgs.nixlore.dev>
References: <51535@nixpkgs.nixlore.dev> <51535.rc238906398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51535#discussion_r238908422
X-GitHub-Login: thoughtpolice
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

Do they actually put quotes, though? I should have double checked, I just left them to make it a bit more clear they're of `string` type.
