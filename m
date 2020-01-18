From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Sat, 18 Jan 2020 17:55:44 +0000
Message-ID: <77830.rc368239617@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc368226232@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc368226232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r368239617
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -0,0 +1,290 @@
> [...]
> +      example = "*               @ALL               8";
> +      description = ''
> +        Access Control Lists: see <link xlink:href="https://www.dokuwiki.org/acl"/>
> +        Mutually exclusive with services.dokuwiki.aclFile
> +      '';
> +    };
> +
> +    aclFile = mkOption {

That is true, if we have password file mutable, the acl file can be mutable too. In that case, I vote for keeping acl as it is right now, but remove the ```users``` optiom.
