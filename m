From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.transformers: init at 2.2.1
Date: Sat, 07 Dec 2019 05:00:20 +0000
Message-ID: <75106.rc355100552@nixpkgs.nixlore.dev>
In-Reply-To: <75106.patch.8f5fe9637ac8@nixpkgs.nixlore.dev>
References: <75106@nixpkgs.nixlore.dev> <75106.patch.8f5fe9637ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75106#discussion_r355100552
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sacremoses/default.nix b/pkgs/development/python-modules/sacremoses/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner = "alvations";
> +    repo = pname;
> +    rev = "${version}";
> +    sha256 = "1gzr56w8yx82mn08wax5m0xyg15ym4ri5l80gmagp8r53443j770";
> +  };
> +
> +  propagatedBuildInputs = [ click six tqdm joblib ];
> +

do you mind adding tests? their important to ensure that you aren't broken by dependency bumps

```

  checkInputs = [ pytest ];
  # ignore tests which call to remote host
  checkPhase = ''
    pytest -k 'not truecase'
  '';
```
