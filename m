From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/dockd: add new service
Date: Mon, 19 Nov 2018 12:22:54 +0000
Message-ID: <49734.rc234598644@nixpkgs.nixlore.dev>
In-Reply-To: <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
References: <49734@nixpkgs.nixlore.dev> <49734.patch.07a4b64deac1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49734#discussion_r234598644
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/dockd.nix b/nixos/modules/services/hardware/dockd.nix
> @@ -29,65 +31,131 @@ in
> [...]
>        description = ''
> -        Path to the executable to execute when the ThinkPad is placed
> -        on the dock.
> -        Ignored if the "dockHook" option is set.
> +        Path to the executable to run when the ThinkPad is placed on the dock.
> +        If set, make sure the file exists and is executable by the user of the session.
> +
> +        Example: "/etc/dockd/dock.hook"

For examples, you can use a `mkOption` argument attribute like `example = "/etc/dockd/dock.hook";`
