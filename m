From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:27:33 +0000
Message-ID: <64989.rc304553294@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.b7eb5b6f7904@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.b7eb5b6f7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304553294
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executor/default.nix b/pkgs/development/python-modules/executor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0rc14vjx3d6irfaw0pczzw1pn0xjl7xikv32hc1fvxv2ibnldv5d";
> +  };
> +
> +  propagatedBuildInputs = [ coloredlogs property-manager fasteners ];
> +
> +  # testing requires sudo, disable
> +  # checkInputs = [ virtualenv ];
> +  doCheck = false;

still preferred to just ignore tests that are impure.
```suggestion
  checkInputs = [ pytest mock virtualenv ];

  checkPhase = ''
    pytest . -k "not option and not retry \
                 and not remote and not ssh \
                 and not foreach and not local_context"
  '';
```
