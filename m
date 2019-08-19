From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.easysnmp: init at 0.2.5; python3Packages.poster3: init at 0.8.1
Date: Mon, 19 Aug 2019 18:52:59 +0000
Message-ID: <66645.rc315360484@nixpkgs.nixlore.dev>
In-Reply-To: <66645.rc314397754@nixpkgs.nixlore.dev>
References: <66645@nixpkgs.nixlore.dev> <66645.rc314397754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66645#discussion_r315360484
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/easysnmp/default.nix b/pkgs/development/python-modules/easysnmp/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +  buildInputs = [
> +    pkgs.net_snmp
> +    pkgs.openssl
> +    pkgs.gcc
> +    ipython
> +  ];
> +
> +  patches = [./easysnmp.patch];

maybe, but it looks like the current state was for an old version of pytest.... I would say it has bitrotted beyond intended use. 

The most proper thing would be to try and upstream the changes and just amend the next bump. But the repo seems like it's kind of inactive.
