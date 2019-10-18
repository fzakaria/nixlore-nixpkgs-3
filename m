From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Fri, 18 Oct 2019 16:08:11 +0000
Message-ID: <71263.rc336566321@nixpkgs.nixlore.dev>
In-Reply-To: <71263.rc336189636@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev> <71263.rc336189636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#discussion_r336566321
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/confuse/default.nix b/pkgs/development/python-modules/confuse/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "5977c6a876b179f8c86ecaf530cc24bf00baaad028c3350b502ee6949536188c";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml ];
> +
> +  doCheck = false;

tox is not what you want, instead you want the other test inputs like pytest or what ever they use, then run the test suite with those. Generally people add tox as a convience to their own workflows, but it's relevant in nixpkgs since a python interpreter is parameterized to begin with.
