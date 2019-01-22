From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.grandalf: init at 0.6
Date: Tue, 22 Jan 2019 02:15:25 +0000
Message-ID: <54403.rc249622337@nixpkgs.nixlore.dev>
In-Reply-To: <54403.patch.ad7c305faca9@nixpkgs.nixlore.dev>
References: <54403@nixpkgs.nixlore.dev> <54403.patch.ad7c305faca9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54403#discussion_r249622337
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grandalf/default.nix b/pkgs/development/python-modules/grandalf/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  checkInputs = [ pytest pytestrunner ];
> +
> +  patches = [ ./no-setup-requires-pytestrunner.patch ];
> +
> +  checkPhase = ''
> +    pytest tests

Don't know why I have to set this up for tests to run, maybe setup.py is misconfigured. In that case, the pytest-runner appears useless as that's for setup.py right?
