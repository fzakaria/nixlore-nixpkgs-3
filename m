From: "melsigl" <melsigl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.confuse: init at 1.0.0
Date: Tue, 22 Oct 2019 19:37:47 +0000
Message-ID: <71263.rc337711136@nixpkgs.nixlore.dev>
In-Reply-To: <71263.rc336189636@nixpkgs.nixlore.dev>
References: <71263@nixpkgs.nixlore.dev> <71263.rc336189636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71263#discussion_r337711136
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

thank you @jonringer for your valuable input! After fiddling with getting the tests running I found that this perticular version (`1.0.0`) does not yet include `test/__init__.py` in `MANIFEST.in`. According to their corresponding issue (https://github.com/beetbox/confuse/issues/54), they want to deliver this in the new version `1.0.1`, which is still in preparation.
