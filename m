From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudmonkey: init at 5.3.3 with related dependency argcomplete: init at 1.8.2
Date: Mon, 29 May 2017 20:41:07 +0000
Message-ID: <26124.rc118984216@nixpkgs.nixlore.dev>
In-Reply-To: <26124.rc118981698@nixpkgs.nixlore.dev>
References: <26124@nixpkgs.nixlore.dev> <26124.rc118981698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26124#discussion_r118984216
X-GitHub-Login: womfoo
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

You're right, now moved `coverage` and `flake8` to a commented `buildInputs` while tests are disabled. I've also manually tested the package and it works fine.
