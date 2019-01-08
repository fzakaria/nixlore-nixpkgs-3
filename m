From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Tue, 08 Jan 2019 03:19:32 +0000
Message-ID: <53416.rc245867405@nixpkgs.nixlore.dev>
In-Reply-To: <53416.patch.c1f2d3dd872f@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.patch.c1f2d3dd872f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r245867405
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/default.nix b/pkgs/servers/web-apps/funkwhale/default.nix
> @@ -0,0 +1,42 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +with pkgs;

`import <nixpkgs> {}` is disallowed in nixpkgs because it's impure. Take dependencies as arguments, look at the other packages and read up on callPackage.
