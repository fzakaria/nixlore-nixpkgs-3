From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stapler: init at 2016-04-24
Date: Wed, 01 Nov 2017 22:54:06 +0000
Message-ID: <30386.rc148406485@nixpkgs.nixlore.dev>
In-Reply-To: <30386.rc148405730@nixpkgs.nixlore.dev>
References: <30386@nixpkgs.nixlore.dev> <30386.rc148405730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30386#discussion_r148406485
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

Actually also need to `patchShebangs stapler` since the test script runs the stapler command. I'd suggest to have something like
```
  patchPhase = ''
    patchShebangs staplelib/tests.py
    patchShebangs stapler
  '';

  checkPhase = "staplelib/tests.py";
```
