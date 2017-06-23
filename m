From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: restore bridge slaves
Date: Fri, 23 Jun 2017 18:44:16 +0000
Message-ID: <26765.rc123819358@nixpkgs.nixlore.dev>
In-Reply-To: <26765.patch.147f7e87b0f8@nixpkgs.nixlore.dev>
References: <26765@nixpkgs.nixlore.dev> <26765.patch.147f7e87b0f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26765#discussion_r123819358
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -251,6 +251,11 @@ let
>                  ${i}
>                '')}" > /run/${n}.interfaces
>  
> +              # Enslave previously attached interfaces
> +              [ -f /run/${n}.slaves ] && for ifname in `cat /run/${n}.slaves`; do

As I said in a comment on the whole pull request, I don't like the idea here. If a service (container) is depending on the bridge, the dependency should be defined so that systemd can stop and start the dependencies accordingly.

The code above this change "Save list of enslaved interfaces" is saving this services state _while it is running_.

What you are doing is saving state _while the service is not running_. Which I believe is really stuff that either should be 'saved' by the whole nix packaging/configuration thing or not need saving at all.
