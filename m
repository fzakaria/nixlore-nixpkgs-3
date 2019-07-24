From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 24 Jul 2019 19:01:00 +0000
Message-ID: <64989.rc306972384@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.b7eb5b6f7904@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.b7eb5b6f7904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r306972384
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/executor/default.nix b/pkgs/development/python-modules/executor/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    rev = version;
> +    sha256 = "0rc14vjx3d6irfaw0pczzw1pn0xjl7xikv32hc1fvxv2ibnldv5d";
> +  };
> +
> +  propagatedBuildInputs = [ coloredlogs property-manager fasteners ];
> +
> +  checkInputs = [ pytest mock virtualenv ];
> +  # testing requires sudo, disable them

also could be removed, or change
```suggestion
# ignore impure tests
```
