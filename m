From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudmonkey: init at 5.3.3 with related dependency argcomplete: init at 1.8.2
Date: Mon, 29 May 2017 20:09:13 +0000
Message-ID: <26124.rc118981698@nixpkgs.nixlore.dev>
In-Reply-To: <26124.patch.a61e58b12106@nixpkgs.nixlore.dev>
References: <26124@nixpkgs.nixlore.dev> <26124.patch.a61e58b12106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26124#discussion_r118981698
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argcomplete/default.nix b/pkgs/development/python-modules/argcomplete/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0sslhl1klvh92c8hjsz3y3mmnpcqspcgi49g5cik2rpbfkhcsb3s";
> +  };
> +
> +  doCheck = false; # bash-completion test fails with "compgen: command not found".
> +
> +  propagatedBuildInputs = [ coverage dicttoxml flake8 pexpect prettytable requests_toolbelt ];

are all of these runtime dependencies? To me, it seems like some (like flake8) are only needed for tests
