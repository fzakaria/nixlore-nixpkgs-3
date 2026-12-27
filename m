From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: 262.2 -> 263
Date: Sun, 27 Dec 2026 13:26:15 +0000
Message-ID: <594575.rc5066499651@nixpkgs.nixlore.dev>
In-Reply-To: <594575.rc5066252753@nixpkgs.nixlore.dev>
References: <594575@nixpkgs.nixlore.dev> <594575.rc5066252753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594575#discussion_r5066499651
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -207,6 +207,7 @@ let
>    ++ optionals cfg.package.withTimedated [
>      "dbus-org.freedesktop.timedate1.service"
>      "systemd-timedated.service"
> +    "systemd-timedated.socket"
>    ]
>    ++ optionals cfg.package.withLocaled [
>      "dbus-org.freedesktop.locale1.service"

Tbh I don't feel comfortable doing this right now as it's not obvious to me which unit files are produced by which option. We also want to get rid of systemdMinimal, so I don't think it's too important to get a NixOS with systemdMinimal going (I'm not sure it even works right now). Although I generally want us to support different systemd configurations in NixOS.
