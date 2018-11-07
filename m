From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: prepare for python3 switch
Date: Wed, 07 Nov 2018 13:07:23 +0000
Message-ID: <49858.rc231496209@nixpkgs.nixlore.dev>
In-Reply-To: <49858.patch.dc74c44e6732@nixpkgs.nixlore.dev>
References: <49858@nixpkgs.nixlore.dev> <49858.patch.dc74c44e6732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49858#discussion_r231496209
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -78,9 +85,7 @@ in python2Packages.buildPythonApplication rec {
>    doCheck = true;
>    checkPhase = "python -m twisted.trial test";
>  
> -  buildInputs = with python2Packages; [
> -    mock setuptoolsTrial
> -  ];
> +  buildInputs = [ mock setuptoolsTrial ];

`checkInputs`?
