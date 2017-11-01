From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stapler: init at 2016-04-24
Date: Wed, 01 Nov 2017 22:49:36 +0000
Message-ID: <30386.rc148405730@nixpkgs.nixlore.dev>
In-Reply-To: <30386.patch.823beea7dc2b@nixpkgs.nixlore.dev>
References: <30386@nixpkgs.nixlore.dev> <30386.patch.823beea7dc2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30386#discussion_r148405730
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/stapler/default.nix b/pkgs/tools/typesetting/stapler/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    rev = "7c153e6a8f52573ff886ebf0786b64e17699443a";
> +    sha256 = "1wyrsfp2zrc23k853if4lp2lp0rzscsg1g4wijks0gha1zap94wy";
> +  };
> +
> +  propagatedBuildInputs = [ pypdf2 more-itertools ];
> +
> +  checkPhase = ''
> +    staplelib/tests.py

Python is not in PATH here so need to do `patchShebangs staplelib/tests.py` before running the test script.
