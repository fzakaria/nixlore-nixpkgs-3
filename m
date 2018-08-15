From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] slack-cli: init at 0.18.0
Date: Wed, 15 Aug 2018 13:25:22 +0000
Message-ID: <45055.rc210266622@nixpkgs.nixlore.dev>
In-Reply-To: <45055.patch.026f49e28c53@nixpkgs.nixlore.dev>
References: <45055@nixpkgs.nixlore.dev> <45055.patch.026f49e28c53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45055#discussion_r210266622
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16695,7 +16695,9 @@ with pkgs;
>  
>    slack = callPackage ../applications/networking/instant-messengers/slack { };
>  
> -  slack-cli = callPackage ../tools/networking/slack-cli { };
> +  wrapSlackCli = callPackage ../tools/networking/slack-cli/wrapper.nix { };
> +  slack-cli-unwrapped = callPackage ../tools/networking/slack-cli { };
> +  slack-cli = wrapSlackCli slack-cli-unwrapped;

Is there a reason to add all 3 of these to `all-packages.nix`?
