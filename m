From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Sat, 18 Jan 2020 14:30:51 +0000
Message-ID: <77830.rc368229742@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc368226232@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc368226232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r368229742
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

@mmahut yes sorry I should have provided a more complete answer. We should omit the `users` option in favor of the `usersFile` option so we don't encourage people to store credentials in the nix store. There is always the fallback that users who absolutely insist on store credentials in the nix store can write `usersFile = pkgs.writeText "bad-idea.txt" '' credentials here '';`

How does this sound to you @1000101?
