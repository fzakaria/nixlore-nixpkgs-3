From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.glances: add graph support
Date: Sun, 13 Jan 2019 12:18:27 +0000
Message-ID: <53847.c453824966@nixpkgs.nixlore.dev>
In-Reply-To: <53847@nixpkgs.nixlore.dev>
References: <53847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53847#issuecomment-453824966
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either they need to know a package name, or they need to know a flag for which they need to look at the expression, there isn't much difference. 

I think a better solution here is to provide a `glances` derivation in `all-packages.nix` that composes an environment. Judging from the `README` there are a lot of optional dependencies. One could have something similar as say `home-assistant`. The Python package of `glances` itself could then stay either here or be moved.

Either `python.withPackages` is used to build the env, and then another derivation that symlinks only the parts of interest, or `PYTHONPATH` is set, using `makePythonPath`. I think here the latter is easiest.
