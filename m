From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.qiskit: 0.14.0 -> 0.17.0
Date: Wed, 29 Jan 2020 16:48:03 +0000
Message-ID: <78772.rc372502234@nixpkgs.nixlore.dev>
In-Reply-To: <78772.patch.2133da1923fa@nixpkgs.nixlore.dev>
References: <78772@nixpkgs.nixlore.dev> <78772.patch.2133da1923fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78772#discussion_r372502234
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix b/pkgs/development/python-modules/qiskit-ibmq-provider/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +          inherit (oldAttrs) pname;
> +          inherit version;
> +          sha256 = "08e3c3e0535befa4f0c4443824496c03ecc25062debbcf895874f8a0b4c97c9f";
> +        };
> +      }
> +    )
> +  );
> +in

not allowed in python-modules, will create incoherent imports if another package picks up the default version. If this package just needs to export the executable, then we can move this package out of `python-modules`. But overriding is not allowed in `python-modules`
