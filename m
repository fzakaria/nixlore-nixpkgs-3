From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] connman: 1.37 -> 1.38
Date: Wed, 04 Mar 2020 12:19:30 +0000
Message-ID: <80812.rc387630055@nixpkgs.nixlore.dev>
In-Reply-To: <80812.rc387341499@nixpkgs.nixlore.dev>
References: <80812@nixpkgs.nixlore.dev> <80812.rc387341499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80812#discussion_r387630055
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/connman/connman.nix b/pkgs/tools/networking/connman/connman.nix
> @@ -21,7 +21,6 @@
>  , enableVpnc ? true
>  , vpnc ? true
>  , enablePolkit ? true
> -, polkit ? null

`configure.ac` includes these lines:
```
POLKIT_DATADIR="`$PKG_CONFIG --variable=actiondir polkit`"
POLKIT_DATADIR=""
```
The first line accesses polkit data, the second line discards it. So for now it's indeed unused, but that may change unexpectedly. But let's do what AUR does and keep it out.
