From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sendgrid-python: init at 6.1.1
Date: Mon, 03 Feb 2020 19:09:38 +0000
Message-ID: <78649.rc374285539@nixpkgs.nixlore.dev>
In-Reply-To: <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
References: <78649@nixpkgs.nixlore.dev> <78649.patch.4d359455d0f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78649#discussion_r374285539
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sendgrid/default.nix b/pkgs/development/python-modules/sendgrid/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  version = "6.1.1"; 
> + 
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5ad98598c13b8cf5545d20f6fb6ecf967a08b48e3e175affabd82cfc71522d01";
> +  };
> +
> +  doCheck = false; # fails due to missing file sendgrid/helpers/inbound/config.yml, https://github.com/sendgrid/sendgrid-python/issues/868

should be able to disable certain tests which care
```
  checkPhase = ''
    pytest --ignore=tests/test_app.py
  '';
```
