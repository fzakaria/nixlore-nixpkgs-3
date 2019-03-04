From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ethminer: init at 0.18.0-rc.0
Date: Mon, 04 Mar 2019 20:32:46 +0000
Message-ID: <55422.rc262230769@nixpkgs.nixlore.dev>
In-Reply-To: <55422.patch.8fb48ffb55e7@nixpkgs.nixlore.dev>
References: <55422@nixpkgs.nixlore.dev> <55422.patch.8fb48ffb55e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55422#discussion_r262230769
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/cli11/default.nix b/pkgs/development/tools/misc/cli11/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  checkInputs = [ boost python ];
> +
> +  doCheck = true;
> +
> +  preConfigure = stdenv.lib.optionalString doCheck ''

This `stdenv.lib.optionalString doCheck` only changes behavior if somebody changes the very line just above this one by setting `doCheck = false`, it won't have any effect when somebody sets `doCheck` from outside. So I think this condition can be removed.
