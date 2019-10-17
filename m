From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35Packages.sqlalchemy: fix tests
Date: Thu, 17 Oct 2019 00:40:59 +0000
Message-ID: <71253.rc335768172@nixpkgs.nixlore.dev>
In-Reply-To: <71253.rc335767476@nixpkgs.nixlore.dev>
References: <71253@nixpkgs.nixlore.dev> <71253.rc335767476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71253#discussion_r335768172
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlalchemy/default.nix b/pkgs/development/python-modules/sqlalchemy/default.nix
> @@ -23,7 +23,7 @@ buildPythonPackage rec {
>    '';
>  
>    checkPhase = ''
> -    pytest test
> +    pytest test -k 'not exception_persistent_flush_py3k'

this is very true... I'll edit it
