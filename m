From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitolite: wrap gitolite-shell
Date: Thu, 05 Dec 2019 16:32:46 +0000
Message-ID: <75005.rc354418119@nixpkgs.nixlore.dev>
In-Reply-To: <75005.patch.a405b0cef64a@nixpkgs.nixlore.dev>
References: <75005@nixpkgs.nixlore.dev> <75005.patch.a405b0cef64a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75005#discussion_r354418119
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitolite-fcgiwrap.nix b/nixos/tests/gitolite-fcgiwrap.nix
> @@ -0,0 +1,93 @@
> [...]
> +                services.nginx = {
> +                  enable = true;
> +                  recommendedProxySettings = true;
> +                  virtualHosts."server".locations."/git".extraConfig = ''
> +                    # turn off gzip as git objects are already well compressed
> +                    gzip off;
> +
> +                    # use file based basic authentication

btw those comments were copy/pasted from some gist. I hope it's still fine.
