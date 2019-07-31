From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] systemd: 239 -> 242
Date: Wed, 31 Jul 2019 08:21:29 +0000
Message-ID: <61321.rc309093822@nixpkgs.nixlore.dev>
In-Reply-To: <61321.rc309082952@nixpkgs.nixlore.dev>
References: <61321@nixpkgs.nixlore.dev> <61321.rc309082952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61321#discussion_r309093822
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -207,13 +183,37 @@ in stdenv.mkDerivation rec {
> [...]
>    # The interface version prevents NixOS from switching to an
>    # incompatible systemd at runtime.  (Switching across reboots is
>    # fine, of course.)  It should be increased whenever systemd changes
>    # in a backwards-incompatible way.  If the interface version of two
>    # systemd builds is the same, then we can switch between them at
>    # runtime; otherwise we can't and we need to reboot.
> -  passthru.interfaceVersion = 2;
> +  passthru.interfaceVersion = 3;

After re-exec the userspace was no longer able to talk to the daemon. 

See https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-491582147 & https://github.com/NixOS/nixpkgs/pull/61321#issuecomment-491588363. Unfortunately the paste did expire :/

If we come up with a better way to handle these kinds of scenarios that would be great.

Rebooting every once in a while after your pid 1 did a major version change doesn't sound unreasonable to me.
