From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Sat, 18 Jan 2020 13:09:43 +0000
Message-ID: <77830.rc368226232@nixpkgs.nixlore.dev>
In-Reply-To: <77830.patch.8bab2dec10d8@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.patch.8bab2dec10d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r368226232
X-GitHub-Login: aanderse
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

I think this option should go. Or the `acl` option... but probably this one. Keeping the `acl` option encourages an immutable system, which is what we want. In the case that you can't use `acl` and need a file, presumably to manage things in a system mutable way, a note could be added to override `services.phpfpm.pools.dokuwiki.phpEnv.DOKUWIKI_ACL_AUTH_CONFIG` and you're good to go. Same for the `usersFile` option.

What do you think?
