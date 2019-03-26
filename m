From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcp: cross compile
Date: Tue, 26 Mar 2019 15:40:08 +0000
Message-ID: <58305.rc269171934@nixpkgs.nixlore.dev>
In-Reply-To: <58305.patch.f9a4a6e03834@nixpkgs.nixlore.dev>
References: <58305@nixpkgs.nixlore.dev> <58305.patch.f9a4a6e03834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58305#discussion_r269171934
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dhcp/default.nix b/pkgs/tools/networking/dhcp/default.nix
> @@ -57,6 +63,8 @@ stdenv.mkDerivation rec {
>        substituteInPlace configure --replace "/usr/bin/file" "${file}/bin/file"
>        sed -i "includes/dhcpd.h" \
>  	-"es|^ *#define \+_PATH_DHCLIENT_SCRIPT.*$|#define _PATH_DHCLIENT_SCRIPT \"$out/sbin/dhclient-script\"|g"
> +
> +      export AR=$(${buildPackages.which}/bin/which $AR)

I think the better way to do this is:

```
export AR=${stdenv.cc.bintools.bintools}/bin/${stdenv.cc.targetPrefix}ar
