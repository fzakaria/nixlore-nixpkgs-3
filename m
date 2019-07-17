From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.rotate-backups: init at 6.0
Date: Wed, 17 Jul 2019 17:24:47 +0000
Message-ID: <64989.rc304552094@nixpkgs.nixlore.dev>
In-Reply-To: <64989.patch.1de0c3275a96@nixpkgs.nixlore.dev>
References: <64989@nixpkgs.nixlore.dev> <64989.patch.1de0c3275a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64989#discussion_r304552094
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coloredlogs/default.nix b/pkgs/development/python-modules/coloredlogs/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    owner  = "xolox";
> +    repo   = "python-coloredlogs";
> +    rev    = version;
> +    sha256 = "0rdvp4dfvzhx7z7s2jdl3fv7x1hazgpy5gc7bcf05bnbv2iia54a";
> +  };
> +
> +  checkPhase = ''
> +    export PATH=$PATH:$out/bin

this overwrites all of the checkPhase
```suggestion
    PATH=$PATH:$out/bin pytest .
```
