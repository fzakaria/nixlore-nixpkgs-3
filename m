From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-synapse: prepare for python3 switch
Date: Mon, 29 Oct 2018 14:12:36 +0000
Message-ID: <48695.rc228940845@nixpkgs.nixlore.dev>
In-Reply-To: <48695.patch.74a9f06a0fb9@nixpkgs.nixlore.dev>
References: <48695@nixpkgs.nixlore.dev> <48695.patch.74a9f06a0fb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48695#discussion_r228940845
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
> @@ -1,30 +1,39 @@
> [...]
> -      sha256 = "0ss7ld3bpmqm8wcs64q1kb7vxlpmwk9lsgq0mh21a9izyfc7jb2l";
> -    };
> +      matrix-synapse-ldap3 = super.buildPythonPackage rec {
> +        pname = "matrix-synapse-ldap3";
> +        version = "0.1.3";
>  
> -    propagatedBuildInputs = with python2Packages; [ service-identity ldap3 twisted ];
> +        src = fetchFromGitHub {

Why not `fetchPypi`? Are the tests missing?
