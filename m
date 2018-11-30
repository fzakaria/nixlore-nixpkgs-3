From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Fri, 30 Nov 2018 18:25:29 +0000
Message-ID: <38665.rc237956372@nixpkgs.nixlore.dev>
In-Reply-To: <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r237956372
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,170 @@
> [...]
> +  cockroachdb = cfg.package;
> +
> +  escape = builtins.replaceStrings ["%"] ["%%"];
> +
> +  secureArg = insecure: certsDir:
> +    if insecure then "--insecure " else
> +    if (!isNull certsDir) then "--certs-dir=${certsDir} " else
> +    throw  "error: cockroachdb must specify either insecure or certsDir";

This is better done as an `assertion` in the module implementation, IMO.
