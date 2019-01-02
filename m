From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init openra-mods
Date: Wed, 02 Jan 2019 02:16:21 +0000
Message-ID: <53163.rc244655289@nixpkgs.nixlore.dev>
In-Reply-To: <53163.rc244652822@nixpkgs.nixlore.dev>
References: <53163@nixpkgs.nixlore.dev> <53163.rc244652822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53163#discussion_r244655289
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra-mods/Makefile-ca.patch b/pkgs/games/openra-mods/Makefile-ca.patch
> @@ -0,0 +1,25 @@
> +diff --git a/Makefile b/Makefile

Good suggestion, sometimes you become blind to obvious solutions like these. A symlink was not allowed, but `makeWrapper ${coreutils}/bin/true fetch-engine.sh` works great.
