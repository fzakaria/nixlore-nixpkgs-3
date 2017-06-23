From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network interfaces: restore bridge slaves
Date: Fri, 23 Jun 2017 18:39:31 +0000
Message-ID: <26765.rc123818232@nixpkgs.nixlore.dev>
In-Reply-To: <26765.patch.147f7e87b0f8@nixpkgs.nixlore.dev>
References: <26765@nixpkgs.nixlore.dev> <26765.patch.147f7e87b0f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26765#discussion_r123818232
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -232,7 +232,7 @@ let
>              before = [ "network-setup.service" (subsystemDevice n) ];
>              serviceConfig.Type = "oneshot";
>              serviceConfig.RemainAfterExit = true;
> -            path = [ pkgs.iproute ];
> +            path = with pkgs; [ iproute gawk ];

see below, if you can do without awk, this is also not needed.
