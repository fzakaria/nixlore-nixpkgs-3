From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.slackclient:1.0.0 -> 1.2.1 | refactor
Date: Wed, 01 Aug 2018 10:54:43 +0000
Message-ID: <44155.rc206835968@nixpkgs.nixlore.dev>
In-Reply-To: <44155.rc205969901@nixpkgs.nixlore.dev>
References: <44155@nixpkgs.nixlore.dev> <44155.rc205969901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44155#discussion_r206835968
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slackclient/default.nix b/pkgs/development/python-modules/slackclient/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ websocket_client requests six ];
> +
> +  checkInputs = [ pytest codecov coverage mock pytestcov pytest-mock responses flake8 ];
> +  # test_server.py fails because it needs connection (I think);
> +  checkPhase = ''
> +    flake8 slackclient

You can just remove this line from `checkPhase`.
