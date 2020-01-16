From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dokuwiki: init module
Date: Thu, 16 Jan 2020 22:50:55 +0000
Message-ID: <77830.rc367690825@nixpkgs.nixlore.dev>
In-Reply-To: <77830.rc367679426@nixpkgs.nixlore.dev>
References: <77830@nixpkgs.nixlore.dev> <77830.rc367679426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77830#discussion_r367690825
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
> @@ -0,0 +1,281 @@
> [...]
> +            options.forceSSL.default = true;
> +            options.enableACME.default = true;
> +          }
> +      );
> +      default = {forceSSL = true; enableACME = true;};
> +      example = {
> +        serverAliases = [
> +          "wiki.\${config.networking.domain}"

That's just an example, but I can change it if this is considered a flaw, of course.
