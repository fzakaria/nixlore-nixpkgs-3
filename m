From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.rq: init at 1.1.0
Date: Tue, 09 Jul 2019 21:16:19 +0000
Message-ID: <64525.rc301797738@nixpkgs.nixlore.dev>
In-Reply-To: <64525.patch.3188402aab10@nixpkgs.nixlore.dev>
References: <64525@nixpkgs.nixlore.dev> <64525.patch.3188402aab10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64525#discussion_r301797738
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rq/default.nix b/pkgs/development/python-modules/rq/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  version = "1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0rx8xji473ggmcy40v7lh0a69j4nrb4qrp4kp1766qg0swp37pi2";
> +  };
> +
> +  checkInputs = [ pytest ];

For me at least, this _finds_ zero tests, and looking into this project's tests, they appear to heavily depend on having a running redis server (https://github.com/rq/rq/blob/d0884be9296cf2cba2428d5d90cdeda65a550296/run_tests), which is something we can't do. So you're probably better off adding `doCheck = false` and a comment of something like "tests require a running redis server".
