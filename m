From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:33:52 +0000
Message-ID: <78772.rc372493651@nixpkgs.nixlore.dev>
In-Reply-To: <78772.r350238184@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.r350238184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372493651
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ecos/default.nix b/pkgs/development/python-modules/ecos/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  doCheck = true;
> +  checkInputs = [ nose ];
> +  checkPhase = ''
> +    cp -r ./src/ $out/src # Move tests to $out
> +    # Run tests
> +    eval "nosetests $out/src/test_interface.py $out/src/test_interface_bb.py"
> +  '';

should avoid moving unnecessary things to $out
```
    cd src
    # Run tests
    nosetests test_interface.py test_interface_bb.py
```
