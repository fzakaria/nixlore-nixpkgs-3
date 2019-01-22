From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 07:50:45 +0000
Message-ID: <54425.rc249669537@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249486877@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249486877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249669537
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    six
> +    sqlalchemy
> +  ];
> +
> +  doCheck = false;

The tests are accessing the network (localhost). That's why they're failing. And if that weren't prohibited by the sandbox, there still would be no database to access.
