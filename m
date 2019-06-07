From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] TSM client
Date: Fri, 07 Jun 2019 08:41:28 +0000
Message-ID: <61312.rc291501303@nixpkgs.nixlore.dev>
In-Reply-To: <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
References: <61312@nixpkgs.nixlore.dev> <61312.patch.d99462ff5a23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61312#discussion_r291501303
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

This only works if options' effects are independent of the order in which they appear. Is that true for this config file?

It is normally easier (on future maintenance), less error prone and less likely to cause user frustration to not abstract the config file format at all and leave configuration to the user than to abstract only parts of the config file language.
