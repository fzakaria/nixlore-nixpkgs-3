From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] sourcehut: init
Date: Tue, 22 Jan 2019 01:25:49 +0000
Message-ID: <54425.rc249616037@nixpkgs.nixlore.dev>
In-Reply-To: <54425.rc249595330@nixpkgs.nixlore.dev>
References: <54425@nixpkgs.nixlore.dev> <54425.rc249595330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54425#discussion_r249616037
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    six
> +    sqlalchemy
> +  ];
> +
> +  # TypeError: sort_query() missing 1 required positional argument: 'query'
> +  doCheck = !isPy3k;

Trying to filter through the build log but it seems it needs something hosted on localhost?
