From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Tue, 05 Nov 2019 23:49:41 +0000
Message-ID: <72860.rc342856141@nixpkgs.nixlore.dev>
In-Reply-To: <72860.rc342848393@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.rc342848393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r342856141
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/packagekit.nix b/nixos/tests/packagekit.nix
> @@ -13,12 +13,12 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
>  
>      # send a dbus message to activate the service
> -    $machine->succeed("dbus-send --system --type=method_call --print-reply --dest=org.freedesktop.PackageKit /org/freedesktop/PackageKit org.freedesktop.DBus.Introspectable.Introspect");
> +    machine.succeed("dbus-send --system --type=method_call --print-reply --dest=org.freedesktop.PackageKit /org/freedesktop/PackageKit org.freedesktop.DBus.Introspectable.Introspect")
>  
>      # so now it should be running
> -    $machine->succeed("systemctl is-active packagekit.service");
> +    machine.succeed("systemctl is-active packagekit.service")

I believe this should be `wait_for_unit`.
