From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pywbem: 0.10.0 -> 0.12.6
Date: Mon, 03 Dec 2018 14:59:48 +0000
Message-ID: <51253.rc238301256@nixpkgs.nixlore.dev>
In-Reply-To: <51253.rc237703926@nixpkgs.nixlore.dev>
References: <51253@nixpkgs.nixlore.dev> <51253.rc237703926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51253#discussion_r238301256
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywbem/default.nix b/pkgs/development/python-modules/pywbem/default.nix
> @@ -1,50 +1,57 @@
> [...]
> -  propagatedBuildInputs = [ m2crypto ply pyyaml six ];
> +  postPatch = ''
> +    # Uses deprecated library yamlordereddictloader
> +    rm testsuite/test_client.py
>  
> -  checkInputs = [ httpretty lxml mock pytest requests ];
> +    # Wants `wbemcli` in PATH
> +    rm testsuite/test_wbemcli.py

maybe using `installCheckPhase` helps. Also I am not 100% sure, this will add `wbemcli` to PATH. However PATH=$PATH:$out/bin should work then.
