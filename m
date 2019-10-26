From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu-repo: init at 1.8.0
Date: Sat, 26 Oct 2019 17:25:07 +0000
Message-ID: <71992.rc339308380@nixpkgs.nixlore.dev>
In-Reply-To: <71992.rc339308214@nixpkgs.nixlore.dev>
References: <71992@nixpkgs.nixlore.dev> <71992.rc339308214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71992#discussion_r339308380
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mu-repo/default.nix b/pkgs/applications/misc/mu-repo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = with lib;
> +      "mu_repo_" + concatStringsSep "_" (splitVersion version);
> +    sha256 = "1dxfggzbhiips0ww2s93yba9842ycp0i3x2i8vvcx0vgicv3rv6f";
> +  };
> +
> +  checkInputs = [ pytest git ];
> +  checkPhase = "py.test mu_repo";

Fixed.
