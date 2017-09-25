From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tests for Sshuttle on Darwin.
Date: Mon, 25 Sep 2017 19:45:45 +0000
Message-ID: <29757.rc140878418@nixpkgs.nixlore.dev>
In-Reply-To: <29757.patch.08d05f1ef5ff@nixpkgs.nixlore.dev>
References: <29757@nixpkgs.nixlore.dev> <29757.patch.08d05f1ef5ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29757#discussion_r140878418
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sshuttle/default.nix b/pkgs/tools/security/sshuttle/default.nix
> @@ -10,7 +10,7 @@ python3Packages.buildPythonApplication rec {
>      url = "mirror://pypi/s/sshuttle/${name}.tar.gz";
>    };
>  
> -  patches = [ ./sudo.patch ];
> +  patches = [ ./sudo.patch ./darwin.patch ];

that patch is pretty large, could you use `fetchpatch` for it
