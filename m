From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Eduvpn client: init at 1.0.1
Date: Wed, 05 Dec 2018 17:12:18 +0000
Message-ID: <36122.rc239157037@nixpkgs.nixlore.dev>
In-Reply-To: <36122.rc172017937@nixpkgs.nixlore.dev>
References: <36122@nixpkgs.nixlore.dev> <36122.rc172017937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36122#discussion_r239157037
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -21199,6 +21199,8 @@ EOF
>      };
>    };
>  
> +  eduvpn-client = callPackage ../applications/networking/python-eduvpn-client { };

@leenaars You would need to address this before the PR can be merged. Everything that belongs to `python-packages.nix` resides in `development/python-modules`, so you would need to move the expression to `developments/python-modules/eduvpn-client` as suggested above. Other option is to move eduvpn-client back to `all-packages.nix` and keep it at `tools/networking/`, that should be ok only if we assume that nobody is going to use the API from this package.
