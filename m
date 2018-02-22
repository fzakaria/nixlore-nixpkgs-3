From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Patchwork
Date: Thu, 22 Feb 2018 14:12:36 +0000
Message-ID: <35334.rc169965609@nixpkgs.nixlore.dev>
In-Reply-To: <35334.patch.36e5d73f250e@nixpkgs.nixlore.dev>
References: <35334@nixpkgs.nixlore.dev> <35334.patch.36e5d73f250e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35334#discussion_r169965609
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/patchwork/default.nix b/pkgs/applications/networking/instant-messengers/patchwork/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +  nodejs = nodejs-8_x;
> +
> +  yarn2nix = (import (fetchFromGitHub {
> +    owner = "moretea";
> +    repo = "yarn2nix";
> +    rev = "d6e05a521bd92b2647bb7e853363d234f21b2cfd";
> +    sha256 = "1nvpii9p41vrb6zvr8rqcvmycrl6lnzzaif85qj1aavizncgb4wy";
> +  }) {

last time I checked import from derivation was not allowed on Hydra, we would have import yarn2nix into nixpkgs first
