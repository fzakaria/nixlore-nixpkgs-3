From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Sat, 18 Jan 2020 16:00:03 +0000
Message-ID: <77830.rc368233914@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc368226232@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc368226232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r368233914
X-GitHub-Login: 1000101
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

@aanderse dropping users and keeping just usersFile so we don't have it in store sounds good so I'll definitely do that in a moment. But I'd opt for keeping the aclFile since it's really handy if you can edit it directly through the admin interface. Since we'd be keeping usersFile, there will already be a part which is mutable. I'd limit it to these two files only, though.
