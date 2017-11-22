From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thespian: Python library init at 3.8.3
Date: Wed, 22 Nov 2017 08:41:51 +0000
Message-ID: <31923.rc152497244@nixpkgs.nixlore.dev>
In-Reply-To: <31923.patch.2233ae6a9977@nixpkgs.nixlore.dev>
References: <31923@nixpkgs.nixlore.dev> <31923.patch.2233ae6a9977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31923#discussion_r152497244
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/thespian/default.nix b/pkgs/development/python-modules/thespian/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    # fdbbea4edb6bad0ac0e53fc7bc6970e78e12eef4944aa4146bcdcb573201676c";
> +  };
> +
> +  # Do not run the test suite: it takes a long type and uses
> +  # significant system resources.  Thespian tests are performed via
> +  # it's Travis CI configuration and do not need to be duplicated
> +  # here.
> +  doCheck = false;

The problem is here less the time spent, but that it requires network for most tests.
