From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Thu, 02 Aug 2018 23:39:05 +0000
Message-ID: <23590.rc207405888@nixpkgs.nixlore.dev>
In-Reply-To: <23590.patch.23e033901618@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.patch.23e033901618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r207405888
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -112,6 +154,8 @@ in
>          HOME_URL="https://nixos.org/"
>          SUPPORT_URL="https://nixos.org/nixos/support.html"
>          BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
> +        IS_SUPPORTED=${toString config.system.nixosState.isSupported}
> +        SUPPORT_STATE="${toString config.system.nixosState.state}"

[This isn't part of `os-release` it seems](https://www.freedesktop.org/software/systemd/man/os-release.html).

They recommend prefixing new fields:

> Operating system vendors may extend the file format and introduce new fields. It is highly recommended to prefix new fields with an OS specific name in order to avoid name clashes. Applications reading this file must ignore unknown fields. Example: "DEBIAN_BTS="debbugs://bugs.debian.org/""
