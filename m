From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managesieve: init at 0.6
Date: Sun, 13 Oct 2019 05:08:14 +0000
Message-ID: <71028.rc334262999@nixpkgs.nixlore.dev>
In-Reply-To: <71028.patch.77ad50de262f@nixpkgs.nixlore.dev>
References: <71028@nixpkgs.nixlore.dev> <71028.patch.77ad50de262f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71028#discussion_r334262999
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/managesieve/default.nix b/pkgs/development/python-modules/managesieve/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  checkInputs = [ pytestrunner pytest ];
> +  propagatedBuildInputs = [ ];
> +
> +  meta = with lib; {
> +    description = "ManageSieve client library for remotely managing Sieve scripts";
> +    homepage    = "https://managesieve.readthedocs.io/";
> +    license     = [ licenses.gpl3 licenses.psfl ];

maybe add a comment as to why there are 2 licenses:
Python Software Foundation License for the module, GPL v3 for sieveshell and test suite.
