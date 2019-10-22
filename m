From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: enable building with musl
Date: Tue, 22 Oct 2019 10:17:36 +0000
Message-ID: <71560.rc337434262@nixpkgs.nixlore.dev>
In-Reply-To: <71560.patch.7ada1d95cf0a@nixpkgs.nixlore.dev>
References: <71560@nixpkgs.nixlore.dev> <71560.patch.7ada1d95cf0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71560#discussion_r337434262
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -3,6 +3,7 @@
>  , fetchurl
>  , pkgconfig
>  , expat
> +, enableSystemd ? stdenv.isLinux && !stdenv.hostPlatform.isMusl
>  , systemd

Should I set `systemd` to `systemd ? null` as it is done for libusb1?

https://github.com/NixOS/nixpkgs/pull/71563/files#diff-81a3f0c1548ebc7ea522eb8c443aaa01R5
