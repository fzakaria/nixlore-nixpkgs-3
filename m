From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowbar: init at unstable-2020-04-23
Date: Tue, 28 Apr 2020 21:41:03 +0000
Message-ID: <85797.rc416941017@nixpkgs.nixlore.dev>
In-Reply-To: <85797.rc416849932@nixpkgs.nixlore.dev>
References: <85797@nixpkgs.nixlore.dev> <85797.rc416849932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85797#discussion_r416941017
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/crowbar/default.nix b/pkgs/tools/security/crowbar/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "galkan";
> +    repo = pname;
> +    rev = "500d633ff5ddfcbc70eb6d0b4d2181e5b8d3c535";
> +    sha256 = "05m9vywr9976pc7il0ak8nl26mklzxlcqx0p8rlfyx1q766myqzf";
> +  };
> +
> +  propagatedBuildInputs = [ freerdp nmap openvpn python3Packages.paramiko ];

They were not, but I missed their invocations in the python files...
Updated the `patchPhase` accordingly.
