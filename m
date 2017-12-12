From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] [WIP] oslo-config: 4.13.2 -> 5.1.0
Date: Tue, 12 Dec 2017 15:21:40 +0000
Message-ID: <32602.rc156396968@nixpkgs.nixlore.dev>
In-Reply-To: <32602.patch.75e792ceaf5e@nixpkgs.nixlore.dev>
References: <32602@nixpkgs.nixlore.dev> <32602.patch.75e792ceaf5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32602#discussion_r156396968
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bandit/default.nix b/pkgs/development/python-modules/bandit/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  preCheck = ''
> +    export PATH=$PATH:$out/bin
> +  '';
> +
> +  propagatedBuildInputs = [ pbr six pyyaml appdirs stevedore GitPython git ];
> +  checkInputs = [ beautifulsoup4 oslosphinx testtools testscenarios
> +                              testrepository fixtures mock ];
> +  patchPhase = ''

`postPatch` is preferred so that one can still pass in `patches`.
