From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Tue, 04 Dec 2018 07:24:31 +0000
Message-ID: <51306.rc238550413@nixpkgs.nixlore.dev>
In-Reply-To: <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238550413
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,221 @@
> [...]
> +        description = ''
> +          The maximum in-memory storage capacity available to store temporary
> +          data for SQL queries.
> +
> +          This can be a percentage, expressed with a fraction sign or as a
> +          decimal-point number, or any bytes-based unit. For example, "25%",
> +          "0.25" both represent 25% of the available system memory. The values
> +          "1000000000" and "1GB" both represent 1 gigabyte of memory.

Maybe use `<literal>1000000000</literal>` here instead of using quotes, same for the `cache` option.
