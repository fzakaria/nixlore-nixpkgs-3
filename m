From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Mon, 09 Apr 2018 16:50:49 +0000
Message-ID: <38653.rc180160007@nixpkgs.nixlore.dev>
In-Reply-To: <38653.rc180158135@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev> <38653.rc180158135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#discussion_r180160007
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warrant/default.nix b/pkgs/development/python-modules/warrant/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "capless";
> +    repo   = "warrant";
> +    rev    = "ff2e4793d8479e770f2461ef7cbc0c15ee784395";
> +    sha256 = "0gw3crg64p1zx3k5js0wh0x5bldgs7viy4g8hld9xbka8q0374hi";
> +  };
> +
> +  propagatedBuildInputs = [ boto3 envs python-jose-cryptodome requests ];

You should be able to use that as a patch, which would get rid of all problems.
