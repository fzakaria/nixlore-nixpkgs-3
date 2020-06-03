From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomcat: rewrite module
Date: Wed, 03 Jun 2020 06:55:54 +0000
Message-ID: <84377.rc434346636@nixpkgs.nixlore.dev>
In-Reply-To: <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
References: <84377@nixpkgs.nixlore.dev> <84377.patch.0f80afbc1e98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84377#discussion_r434346636
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/tomcat/default.nix b/nixos/modules/services/web-servers/tomcat/default.nix
> @@ -0,0 +1,554 @@
> [...]
> +            />
> +          ''}
> +          ${hostOpts.extraConfig}
> +        </Host>
> +      ''
> +  ;
> +
> +  serverXmlFile = pkgs.writeText "server.xml" ''

by the way `builtins.toXML` does not work for cases like this?
Than escaping would come for free and it might be also faster since it is directly implemented as a native function.
