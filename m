From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Tue, 07 Apr 2020 18:03:12 +0000
Message-ID: <78772.rc405008215@nixpkgs.nixlore.dev>
In-Reply-To: <78772.patch.8b7574006c31@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.patch.8b7574006c31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r405008215
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipyvuetify/default.nix b/pkgs/development/python-modules/ipyvuetify/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    sha256 = "0vg3sdkdhba917xs6gyzwpp10gi2gszihf45cw2llwsfgb7kpfw8";
> +  };
> +
> +  propagatedBuildInputs = [
> +    ipyvue
> +  ];
> +
> +  doCheck = false;  # no tests on PyPi/GitHub

```suggestion
  doCheck = false;  # no tests on PyPi/GitHub
  pythonImportsCheck = [ "ipyvuetify" ];
```
