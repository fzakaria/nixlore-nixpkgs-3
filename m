From: "melsigl" <melsigl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Thu, 17 Oct 2019 20:20:59 +0000
Message-ID: <71263.rc336207725@nixpkgs.nixlore.dev>
In-Reply-To: <71263.rc336189636@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev> <71263.rc336189636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#discussion_r336207725
X-GitHub-Login: melsigl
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

I tried it with `checkInputs = [ tox ];` as this package requires `tox` for testing multiple interpreters (see https://github.com/beetbox/confuse/blob/1619d3ac33d2959cd5f4aa9ad725935b790ad12f/setup.py#L84 and https://github.com/beetbox/confuse/blob/1619d3ac33d2959cd5f4aa9ad725935b790ad12f/tox.ini#L7). However, it fails the check phase with `Error creating virtualenv.`. 
I looked at other projects, which rely on `tox`, but failed to get it to work.
