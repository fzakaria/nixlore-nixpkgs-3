From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some user-set aliases get ignored
Date: Wed, 09 Aug 2017 10:33:06 +0000
Message-ID: <24560.c321217966@nixpkgs.nixlore.dev>
In-Reply-To: <24560@nixpkgs.nixlore.dev>
References: <24560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24560#issuecomment-321217966
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After exploring this issue I have a potential fix.

This fix would be to move the predefined aliases in [nixos/modules/programs/shell.nix](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/shell.nix#L17) to the `environment.shellAliases` option as a default value.

But as soon as the user defines any alias in `environment.shellAliases` de defaults get completely ignored. Using a custom `merge` function for this option should solve this.

Another bonus of using `default` from mkOption is that it will be documented in the nixos options manual.

Please tell me what you think.
