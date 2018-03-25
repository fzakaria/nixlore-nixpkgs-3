From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] compactor: init at 0.11.0
Date: Sun, 25 Mar 2018 19:42:07 +0000
Message-ID: <37680.rc176951493@nixpkgs.nixlore.dev>
In-Reply-To: <37680.patch.88e83b0712a5@nixpkgs.nixlore.dev>
References: <37680@nixpkgs.nixlore.dev> <37680.patch.88e83b0712a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37680#discussion_r176951493
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cddl/default.nix b/pkgs/development/tools/cddl/default.nix
> @@ -0,0 +1,18 @@
> +{ lib, bundlerEnv, ruby }:
> +
> +bundlerEnv rec {
> +  name = "cddl-${version}";
> +  version = (import gemset).cddl.version;

using `pname = "cddl"` should be enough
