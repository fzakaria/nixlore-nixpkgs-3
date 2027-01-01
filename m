From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gokapi: set WorkingDirectory to %S/gokapi
Date: Fri, 01 Jan 2027 15:37:40 +0000
Message-ID: <609624.rc5117351906@nixpkgs.nixlore.dev>
In-Reply-To: <609624.patch.d093a253f3d6@nixpkgs.nixlore.dev>
References: <609624@nixpkgs.nixlore.dev> <609624.patch.d093a253f3d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609624#discussion_r5117351906
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gokapi.nix b/nixos/tests/gokapi.nix
> @@ -18,5 +18,8 @@ in
>      machine.wait_for_unit("gokapi.service")
>      machine.wait_for_open_port(${toString port})
>      machine.succeed("curl --fail http://localhost:${toString port}/")
> +    machine.succeed(
> +        'test "$(readlink /proc/$(systemctl show -p MainPID --value gokapi.service)/cwd)" = "$(readlink -f /var/lib/gokapi)"'
> +    )

Is this not just restesting if systemd `WorkingDirectory` works unnecessarily? 

It does not seem harmful, but does seem somewhat unnecessary?
