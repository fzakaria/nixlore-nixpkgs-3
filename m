From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.robotframework-selenium2library: 1.6.0 -> 3.0.0
Date: Sat, 08 Dec 2018 16:09:01 +0000
Message-ID: <51731.rc240008803@nixpkgs.nixlore.dev>
In-Reply-To: <51731.patch.850b2592c35d@nixpkgs.nixlore.dev>
References: <51731@nixpkgs.nixlore.dev> <51731.patch.850b2592c35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51731#discussion_r240008803
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "robotframework-seleniumlibrary";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "113ee01aa4fbfd322d4816e5704c0187ffcf6a047ea012a66d305f250ab485db";
> +  };
> +
> +  # no tests included in PyPI tarball

Should we instead fetch from GitHub, then?

On GitHub for `robotframework/SeleniumLibrary` (other than for `Selenium2Library`), these two directories are included:
- [`atest`](https://github.com/robotframework/SeleniumLibrary/tree/v3.2.0/atest)
- [`utest`](https://github.com/robotframework/SeleniumLibrary/tree/v3.2.0/utest)
