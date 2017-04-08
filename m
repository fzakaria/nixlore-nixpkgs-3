From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hy: Fix build inputs
Date: Sat, 08 Apr 2017 19:49:51 +0000
Message-ID: <24747.rc110526092@nixpkgs.nixlore.dev>
In-Reply-To: <24747.patch.744594c84e3d@nixpkgs.nixlore.dev>
References: <24747@nixpkgs.nixlore.dev> <24747.patch.744594c84e3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24747#discussion_r110526092
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hy/default.nix b/pkgs/development/interpreters/hy/default.nix
> @@ -9,8 +9,7 @@ pythonPackages.buildPythonApplication rec {
>      sha256 = "1msqv747iz12r73mz4qvsmlwkddwjvrahlrk7ysrcz07h7dsscxs";
>    };
>  
> -  buildInputs = [ pythonPackages.appdirs ];
> -  propagatedBuildInputs = [ pythonPackages.clint pythonPackages.astor pythonPackages.rply ];
> +  propagatedBuildInputs = with pythonPacckages; [ appdirs clint astor rply ];

typo, should be `pythonPackages`
