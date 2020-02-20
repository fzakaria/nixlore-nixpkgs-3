From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.scan-build: init at 2.0.18
Date: Thu, 20 Feb 2020 06:17:32 +0000
Message-ID: <80374.rc381793690@nixpkgs.nixlore.dev>
In-Reply-To: <80374.patch.af8ed4ce2d6c@nixpkgs.nixlore.dev>
References: <80374@nixpkgs.nixlore.dev> <80374.patch.af8ed4ce2d6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80374#discussion_r381793690
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scan-build/default.nix b/pkgs/development/python-modules/scan-build/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "rizsotto";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1fpmpg41314qwy6prwknh0hkclcqc1lm7lbmh4r8scsfzs3zch6b";
> +  };
> +
> +  checkInputs = [ nose ];
> +  checkPhase = "nosetests tests/unit";

not sure what the nose equivalent would be, but I would do this in pytest:
```
  # ignore odd clang tests
  checkInputs  =  [ pytest clang ];
  checkPhase = ''
    pytest tests/unit -k 'not sip and not get_clang_arguments_fails'
  '';
```
