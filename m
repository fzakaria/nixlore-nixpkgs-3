From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/networking-interfaces: make static routes configurable
Date: Mon, 28 Aug 2017 21:35:18 +0000
Message-ID: <27688.rc135641706@nixpkgs.nixlore.dev>
In-Reply-To: <27688.rc135605488@nixpkgs.nixlore.dev>
References: <27688@nixpkgs.nixlore.dev> <27688.rc135605488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27688#discussion_r135641706
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1059,6 +1117,9 @@ in
>            '' + optionalString (i.mtu != null) ''
>              echo "setting MTU to ${toString i.mtu}..."
>              ip link set "${i.name}" mtu "${toString i.mtu}"
> +          '' + ''
> +            echo -n "bringing up interface... "
> +            ip link set "${i.name}" up && echo "done" || (echo "failed"; exit 1)

Ah, I meant the bringing up as a whole but didn't see that this was removed from the addresses service. This is fine! :+1:
