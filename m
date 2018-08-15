From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 13:46:38 +0000
Message-ID: <45055.rc210273391@nixpkgs.nixlore.dev>
In-Reply-To: <45055.rc210266776@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.rc210266776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210273391
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16695,6 +16695,10 @@ with pkgs;
>  
>    slack = callPackage ../applications/networking/instant-messengers/slack { };
>  
> +  wrapSlackCli = callPackage ../tools/networking/slack-cli/wrapper.nix { };
> +  slack-cli-unwrapped = callPackage ../tools/networking/slack-cli { };
> +  slack-cli = wrapSlackCli slack-cli-unwrapped;
> +

@Infinisil what do you think of https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210268395?
