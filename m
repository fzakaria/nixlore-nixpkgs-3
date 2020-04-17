From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/dokuwiki: add support for multi-site, additional plugins and templates
Date: Fri, 17 Apr 2020 13:31:01 +0000
Message-ID: <83769.rc410223571@nixpkgs.nixlore.dev>
In-Reply-To: <83769.rc410188690@nixpkgs.nixlore.dev>
References: <83769@nixpkgs.nixlore.dev> <83769.rc410188690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83769#discussion_r410223571
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -18,244 +19,350 @@ let
> [...]
> +      nginx = mkOption {
> +        type = types.submodule (
> +          recursiveUpdate
> +            (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
> +            {
> +              # Enable encryption by default,
> +              options.forceSSL.default = true;
> +              options.enableACME.default = true;

Sure, could do that, but since you did such a great job in refactoring a few things here and there, I though it would be a nice addition to the PR. But you're right, we can definitely keep it separated, it's just nice to have and not subject of this PR.
