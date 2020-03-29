From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaLulzbot: Fix build breakage around OpenMP compatibility
Date: Sun, 29 Mar 2020 15:18:02 +0000
Message-ID: <83604.rc399811749@nixpkgs.nixlore.dev>
In-Reply-To: <83604.rc399808354@nixpkgs.nixlore.dev>
References: <83604@nixpkgs.nixlore.dev> <83604.rc399808354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83604#discussion_r399811749
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/lulzbot/curaengine.nix b/pkgs/applications/misc/cura/lulzbot/curaengine.nix
> @@ -10,6 +10,8 @@ gcc8Stdenv.mkDerivation rec {
>      sha256 = "0wdkvg1hmqp1gaym804lw09x4ngf5ffasd861jhflpy7djbmkfn8";
>    };
>  
> +  patches = [ ./curaengine-openmp-compat.patch ];

- The patch is purely my own work.
- Upstream has been contacted -- I'm a Lulzbot customer with an active support contract and sent them the patch. That said, they're in the middle of some major corporate churn (sold themselves out of near-bankruptcy to an out-of-state business entity formed as a holding company; moved to that state; have been slowly restaffing after), so a response may take a while.
- The new version of OpenMP does not allow outside variables to be referenced *at all* without an explicit declaration of how they're supposed to be handled. Thus, this was an outright build failure beforehand. The new pragmas copy the initial value from the outer scope into each parallel thread. Since these variables are all constant within the loops, this is clearly correct.
