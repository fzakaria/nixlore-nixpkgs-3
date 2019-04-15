From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cvxpy
Date: Mon, 15 Apr 2019 12:59:20 +0000
Message-ID: <59518.rc275347158@nixpkgs.nixlore.dev>
In-Reply-To: <59518.patch.fdeb5cbdbe0d@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev> <59518.patch.fdeb5cbdbe0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518#discussion_r275347158
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/osqp/default.nix b/pkgs/development/python-modules/osqp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  propagatedBuildInputs = [ numpy future scipy ];
> +
> +  src = fetchFromGitHub {
> +    owner = "oxfordcontrol";
> +    repo = "osqp-python";
> +    rev = "v0.5.0";
> +    fetchSubmodules = true;

Do we really need this? Can we not package that one separately?
