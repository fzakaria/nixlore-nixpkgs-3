From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] environment.shellAliases: change default behavior
Date: Thu, 11 Oct 2018 19:43:33 +0000
Message-ID: <44441.rc224580308@nixpkgs.nixlore.dev>
In-Reply-To: <44441.patch.e4e160cc3990@nixpkgs.nixlore.dev>
References: <44441@nixpkgs.nixlore.dev> <44441.patch.e4e160cc3990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44441#discussion_r224580308
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shell.nix b/nixos/modules/programs/shell.nix
> @@ -8,12 +8,6 @@ with lib;
> [...]
>    config = {
>  
> -    environment.shellAliases =
> -      { ls = "ls --color=tty";
> -        ll = "ls -l";
> -        l  = "ls -alh";
> -      };
> -

Not entirely sure about removing those, they have been there for a long time. I don't personally use them, but maybe some people do. Do other distros have any default aliases?

Also, the cost of keeping these around with the changes in this PR isn't very high, so we might as well just leave them in for the sake of not annoying anybody.
