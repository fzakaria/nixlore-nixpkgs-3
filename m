From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Tue, 14 Aug 2018 12:49:22 +0000
Message-ID: <45003.rc209937323@nixpkgs.nixlore.dev>
In-Reply-To: <45003.patch.74633687703f@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev> <45003.patch.74633687703f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#discussion_r209937323
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces-scripted.nix b/nixos/modules/tasks/network-interfaces-scripted.nix
> @@ -183,14 +183,15 @@ let
> [...]
> +                    brd = "${ip.broadcast}";
>                    in
>                    ''
> -                    echo "${cidr}" >> $state
> +                    echo "${cidr} ${brd}" >> $state
>                      echo -n "adding address ${cidr}... "
> -                    if out=$(ip addr add "${cidr}" dev "${i.name}" 2>&1); then
> +                    if out=$(ip addr add "${cidr}" brd "${brd}" dev "${i.name}" 2>&1); then

Can you also add this feature to `network-interfaces-systemd.nix`? I assume that `+` and `-` does not work there so there should be an `assert` to catch this.
