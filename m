From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Redo DBus configuration
Date: Fri, 17 Feb 2017 10:15:32 +0000
Message-ID: <22864.rc101726115@nixpkgs.nixlore.dev>
In-Reply-To: <22864.rc101723213@nixpkgs.nixlore.dev>
References: <22864@nixpkgs.nixlore.dev> <22864.rc101723213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22864#discussion_r101726115
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7094,6 +7094,11 @@ with pkgs;
>    dbus_libs = dbus;
>    dbus_daemon = dbus.daemon;
>  
> +  makeDBusConf = { suidHelper, serviceDirectories }:

Sounds good to me (`fontconfig` also does this, we may want to refactor both).
