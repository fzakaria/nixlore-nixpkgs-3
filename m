From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ansible py3
Date: Mon, 05 Nov 2018 09:02:04 +0000
Message-ID: <49764.rc230671911@nixpkgs.nixlore.dev>
In-Reply-To: <49764.patch.a8023758b796@nixpkgs.nixlore.dev>
References: <49764@nixpkgs.nixlore.dev> <49764.patch.a8023758b796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49764#discussion_r230671911
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ansible-lint/default.nix b/pkgs/development/tools/ansible-lint/default.nix
> @@ -11,9 +11,9 @@ pythonPackages.buildPythonPackage rec {
>      sha256 = "0cnfgxh5m7alzm811hc95jigbca5vc1pf8fjazmsakmhdjyfbpb7";
>    };
>  
> -  propagatedBuildInputs = with pythonPackages; [ pyyaml six ] ++ [ ansible ];
> +  propagatedBuildInputs = with python3Packages; [ pyyaml six ] ++ [ ansible ];

... and `ansible` by `ansible.override { python3 = python3; }`.
That way, both are using the same set of python packages.
