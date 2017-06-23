From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: restore bridge slaves
Date: Fri, 23 Jun 2017 18:37:42 +0000
Message-ID: <26765.rc123817839@nixpkgs.nixlore.dev>
In-Reply-To: <26765.patch.147f7e87b0f8@nixpkgs.nixlore.dev>
References: <26765@nixpkgs.nixlore.dev> <26765.patch.147f7e87b0f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26765#discussion_r123817839
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -263,6 +268,10 @@ let
>                ip link del "${n}" || true
>                rm -f /run/${n}.interfaces
>              '';
> +            preStop = ''
> +              # Save currently attached slaves
> +              ip link | grep master | awk '{print $2,$9}' | grep "${n}" | cut -d ":" -f 1 > /run/${n}.slaves

I know there is a webpage called useless-use-of-cat. But this here is a useless use of awk and double grep.

Why not just do `ip link |grep "master ${n}" |cut -d' ' f 9` and start two processes less?
