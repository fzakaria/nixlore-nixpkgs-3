From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Port gnome3 like tests to python and udisks2
Date: Tue, 05 Nov 2019 23:46:25 +0000
Message-ID: <72860.rc342855218@nixpkgs.nixlore.dev>
In-Reply-To: <72860.rc342848365@nixpkgs.nixlore.dev>
References: <72860@nixpkgs.nixlore.dev> <72860.rc342848365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72860#discussion_r342855218
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/packagekit.nix b/nixos/tests/packagekit.nix
> @@ -13,12 +13,12 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
>  
>    testScript = ''
> -    startAll;
> +    start_all()
>  
>      # send a dbus message to activate the service
> -    $machine->succeed("dbus-send --system --type=method_call --print-reply --dest=org.freedesktop.PackageKit /org/freedesktop/PackageKit org.freedesktop.DBus.Introspectable.Introspect");
> +    machine.succeed("dbus-send --system --type=method_call --print-reply --dest=org.freedesktop.PackageKit /org/freedesktop/PackageKit org.freedesktop.DBus.Introspectable.Introspect")

Do you mean in the testing driver? I don't think so, but I have some great ideas of all the things that should be added there. Currently they've tried to go for a 1:1 port from the perl one.
