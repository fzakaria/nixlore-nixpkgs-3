From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Shared monitoring plugins
Date: Tue, 08 Aug 2017 07:55:02 +0000
Message-ID: <28025.rc131843853@nixpkgs.nixlore.dev>
In-Reply-To: <28025.rc131835418@nixpkgs.nixlore.dev>
References: <28025@nixpkgs.nixlore.dev> <28025.rc131835418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28025#discussion_r131843853
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -29464,6 +29464,25 @@ EOF
> [...]
> +    src = pkgs.fetchFromGitHub {
> +      owner = "pywbem";
> +      repo = "pywbem";
> +      rev = "v${version}";
> +      sha256 = "0jcwklip03xcni0dvsk9va8ilqz21g4fxwqd5kzvv91slaadfcym";
> +    };
> +    propagatedBuildInputs = with self; [ m2crypto ply pyyaml six ];
> +    doCheck = false;

Actually, now that I have your attention, I was hoping you could clarify something... ;-) If we run the tests, they don't actually run and I am told that 0 tests ran. I have tried adding tox and pytest to ```checkInputs``` but that doesn't change anything. Is there anything obvious I am missing to actually run the tests?
