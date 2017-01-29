From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Sun, 29 Jan 2017 15:22:14 +0000
Message-ID: <16654.rc98355183@nixpkgs.nixlore.dev>
In-Reply-To: <16654.patch.a8cb2afa9810@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev> <16654.patch.a8cb2afa9810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#discussion_r98355183
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/dbus.nix b/nixos/modules/services/system/dbus.nix
> @@ -106,15 +106,14 @@ in
> [...]
> -        group = "messagebus";
> -        setuid = true;
> -        setgid = false;
> -        permissions = "u+rx,g+rx,o-rx";
> -      };
> +    security.wrappers.dbus-daemon-launch-helper = {
> +      source = "${pkgs.dbus.daemon}/libexec/dbus-daemon-launch-helper";
> +      owner = "root";

It's quite nice how this falls out of the new design! (not actionable)
