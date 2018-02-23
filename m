From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsebcli: clean up derivation
Date: Fri, 23 Feb 2018 07:24:09 +0000
Message-ID: <35380.rc170181411@nixpkgs.nixlore.dev>
In-Reply-To: <35380.patch.411b7869d2d8@nixpkgs.nixlore.dev>
References: <35380@nixpkgs.nixlore.dev> <35380.patch.411b7869d2d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35380#discussion_r170181411
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -2,70 +2,52 @@
> [...]
> +        src = oldAttrs.src.override {
> +          version = "2.9.1";
>            sha256 = "0zsqrzlybf25xscgi7ja4s48y2abf9wvjkn47wh984qgs1fq2xy5";
>          };
>        });
>  
> -      semantic-version = super.semantic-version.overridePythonAttrs (oldAttrs: rec {
> -        version = "2.5.0";

Same here for `version`
