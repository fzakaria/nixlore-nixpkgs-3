From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fail2ban: fix work with python3
Date: Thu, 02 Jan 2020 09:47:51 +0000
Message-ID: <76814.rc362415789@nixpkgs.nixlore.dev>
In-Reply-To: <76814.patch.5b6295c96941@nixpkgs.nixlore.dev>
References: <76814@nixpkgs.nixlore.dev> <76814.patch.5b6295c96941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76814#discussion_r362415789
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/fail2ban/default.nix b/pkgs/tools/security/fail2ban/default.nix
> @@ -22,6 +22,8 @@ python3.pkgs.buildPythonApplication {
>      })
>    ];
>  
> +  propagatedBuildInputs = [ gamin ];

Gamin does not support Python 3 and upstream does not recommend using it, hence the removal.
