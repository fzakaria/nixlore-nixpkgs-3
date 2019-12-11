From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/slim: reintroduce
Date: Wed, 11 Dec 2019 05:28:41 +0000
Message-ID: <75389.rc356409051@nixpkgs.nixlore.dev>
In-Reply-To: <75389.patch.debc8b234b47@nixpkgs.nixlore.dev>
References: <75389@nixpkgs.nixlore.dev> <75389.patch.debc8b234b47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75389#discussion_r356409051
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/slim.nix b/nixos/tests/slim.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +    $machine->waitForFile('${user.home}/.Xauthority');
> +    $machine->succeed('xauth merge ${user.home}/.Xauthority');
> +    $machine->waitForWindow('^IceWM ');
> +
> +    # Make sure SLiM doesn't create a log file
> +    $machine->fail('test -e /var/log/slim.log');
> +  '';

Can we port this to the python driver? https://github.com/NixOS/nixpkgs/issues/72828
