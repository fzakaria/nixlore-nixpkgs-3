From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Mon, 03 Aug 2020 20:30:40 +0000
Message-ID: <78649.rc464645557@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r464645557
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    sha256 = "5ad98598c13b8cf5545d20f6fb6ecf967a08b48e3e175affabd82cfc71522d01";
> +  };
> +
> + checkPhase = ''
> +  test --ignore=tests/test_app.py
> + '';
> + 
> + propagatedBuildInputs = [ flask pyyaml six pytest mock codecov coverage python-http-client];

usual order for python packages
```suggestion
 propagatedBuildInputs = [ flask pyyaml six pytest mock codecov coverage python-http-client];
 
 checkPhase = ''
  test --ignore=tests/test_app.py
 '';
```
