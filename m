From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo DBus configuration
Date: Fri, 17 Feb 2017 09:58:43 +0000
Message-ID: <22864.rc101723213@nixpkgs.nixlore.dev>
In-Reply-To: <22864.patch.3e23ec44503d@nixpkgs.nixlore.dev>
References: <22864@nixpkgs.nixlore.dev> <22864.patch.3e23ec44503d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22864#discussion_r101723213
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7094,6 +7094,11 @@ with pkgs;
>    dbus_libs = dbus;
>    dbus_daemon = dbus.daemon;
>  
> +  makeDBusConf = { suidHelper, serviceDirectories }:

makeDBusConf should not be a top-level package. Maybe place it at that pkgs.dbus.makeDBusConf. It would also be specific to the dbus package on which it is called (override compatible).
