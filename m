From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 13:33:36 +0000
Message-ID: <45055.rc210269307@nixpkgs.nixlore.dev>
In-Reply-To: <45055.rc210266776@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.rc210266776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210269307
X-GitHub-Login: infinisil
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

A reason one might prefer a wrapper derivation is when the unwrapped one takes a long time to rebuild but the wrapper should have a quick turnaround time. Changing something in the wrapper doesn't affect the unwrapped one at all and can therefore be very quick.

It's not really needed here, because the unwrapped one is pretty much just a source, the code to wrap it can be put into it directly. So I think this should be changed.
