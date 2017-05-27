From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudmonkey: init at 5.3.3 with related dependency argcomplete: init at 1.8.2
Date: Sat, 27 May 2017 06:36:04 +0000
Message-ID: <26124.rc118814955@nixpkgs.nixlore.dev>
In-Reply-To: <26124.patch.a61e58b12106@nixpkgs.nixlore.dev>
References: <26124@nixpkgs.nixlore.dev> <26124.patch.a61e58b12106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26124#discussion_r118814955
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/argcomplete/default.nix b/pkgs/development/python-modules/argcomplete/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  doCheck = false; # bash-completion test fails with "compgen: command not found".
> +
> +  propagatedBuildInputs = [ coverage dicttoxml flake8 pexpect prettytable requests_toolbelt ];
> +
> +  meta = with lib; {
> +    description = "Bash tab completion for argparse";
> +    homepage = "https://argcomplete.readthedocs.io";
> +    maintainers = maintainers.womfoo;

I think this should be a list.
