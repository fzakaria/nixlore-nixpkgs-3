From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 14 Jun 2019 07:59:18 +0000
Message-ID: <61312.rc293698219@nixpkgs.nixlore.dev>
In-Reply-To: <61312.rc291501303@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.rc291501303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r293698219
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -0,0 +1,301 @@
> [...]
> +          tcpport = builtins.toString config.port;
> +          nodename = config.node;
> +          passwordaccess = if config.genPasswd then "generate" else "prompt";
> +          passworddir = ''"${config.passwdDir}"'';
> +        } // lib.attrsets.optionalAttrs (config.includeExclude!="") {
> +          inclexcl = ''"${pkgs.writeText "inclexcl.dsm.sys" config.includeExclude}"'';
> +        }
> +      );

You can still use `lines` to achieve your goal. A user can completely overwrite generated content by setting the variable with `mkForce`.
