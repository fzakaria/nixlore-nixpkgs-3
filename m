From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-manager: allow executable background
Date: Sat, 10 Nov 2018 13:51:27 +0000
Message-ID: <49492.rc232452686@nixpkgs.nixlore.dev>
In-Reply-To: <49492.rc231536062@nixpkgs.nixlore.dev>
References: <49492@nixpkgs.nixlore.dev> <49492.rc231536062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49492#discussion_r232452686
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -73,7 +73,9 @@ in
>              manage = "desktop";
>              start = d.start
>              + optionalString (needBGCond d) ''
> -              if [ -e $HOME/.background-image ]; then
> +              if [ -x $HOME/.background-image ]; then

I would much rather remove the entire section and let people set their own colours and wallpapers than try to work around every possible edge case here.
