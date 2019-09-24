From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] telepresence: 0.93 -> 0.101
Date: Tue, 24 Sep 2019 02:18:41 +0000
Message-ID: <66054.rc327401734@nixpkgs.nixlore.dev>
In-Reply-To: <66054.rc312783055@nixpkgs.nixlore.dev>
References: <66054@nixpkgs.nixlore.dev> <66054.rc312783055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66054#discussion_r327401734
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/telepresence/default.nix b/pkgs/tools/networking/telepresence/default.nix
> @@ -8,22 +8,22 @@ let
>        url = "https://github.com/datawire/sshuttle.git";
>        rev = "32226ff14d98d58ccad2a699e10cdfa5d86d6269";
>        sha256 = "1q20lnljndwcpgqv2qrf1k0lbvxppxf98a4g5r9zd566znhcdhx3";
> -      leaveDotGit = true;
>      };
>  
> -    buildInputs = p.buildInputs ++ [ git ];
> +    nativeBuildInputs = p.nativeBuildInputs ++ [ git ];

setuptools_scm als supports the environment variable [SETUPTOOLS_SCM_PRETEND_VERSION](https://github.com/pypa/setuptools_scm#environment-variables).
example: https://github.com/NixOS/nixpkgs/blob/03e90ff4328b192cd19aa5a682e3e06e2f1e08f9/pkgs/development/python-modules/python-lz4/default.nix#L31
