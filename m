From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.colormath: init at 3.0.0
Date: Mon, 06 Jan 2020 22:52:47 +0000
Message-ID: <76962.rc363521455@nixpkgs.nixlore.dev>
In-Reply-To: <76962.patch.4793e84b09a6@nixpkgs.nixlore.dev>
References: <76962@nixpkgs.nixlore.dev> <76962.patch.4793e84b09a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76962#discussion_r363521455
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colormath/default.nix b/pkgs/development/python-modules/colormath/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "1nqf5wy8ikx2g684khzvjc4iagkslmbsxxwilbv4jpaznr9lahdl";
> +  };
> +
> +  # Are there no tests?
> +  checkInputs = [ nose ];
> +  checkPhase = "nosetests";
> +
> +  propagatedBuildInputs = [ networkx numpy ];

generally propagatedBuildInputs is ordered before check inputs as they get referenced first during the build

```
  propagatedBuildInputs = [ networkx numpy ];

  checkInputs = [ nose ];
  checkPhase = "nosetests";
```
