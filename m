From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Cvxpy
Date: Mon, 15 Apr 2019 19:31:00 +0000
Message-ID: <59518.rc275511724@nixpkgs.nixlore.dev>
In-Reply-To: <59518.rc275347158@nixpkgs.nixlore.dev>
References: <59518@nixpkgs.nixlore.dev> <59518.rc275347158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59518#discussion_r275511724
X-GitHub-Login: teh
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

I could download the source separately but AFAICT the python module needs the osqp source, i.e. it's not just linking against a library [1].

[1]
https://github.com/oxfordcontrol/osqp-python/blob/master/setup.py#L95
