From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] oslo-config: fix build
Date: Thu, 21 Sep 2017 14:07:01 +0000
Message-ID: <29602.rc140251608@nixpkgs.nixlore.dev>
In-Reply-To: <29602.rc140027497@nixpkgs.nixlore.dev>
References: <29602@nixpkgs.nixlore.dev> <29602.rc140027497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29602#discussion_r140251608
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -18722,6 +18725,31 @@ in {
> [...]
> +  requestsexceptions = buildPythonPackage rec {
> +    pname = "requestsexceptions";
> +    version = "1.3.0";
> +    name = "${pname}-${version}";
> +
> +    propagatedBuildInputs = with self; [ pbr ];
> +
> +    # upstream hacking package is not required for testing

:) 
It's fine. It was just an observation.
