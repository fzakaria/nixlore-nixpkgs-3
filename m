From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freeipa: init at 4.4.3
Date: Tue, 14 Feb 2017 16:44:45 +0000
Message-ID: <22789.rc101082357@nixpkgs.nixlore.dev>
In-Reply-To: <22789.patch.d1e299231e89@nixpkgs.nixlore.dev>
References: <22789@nixpkgs.nixlore.dev> <22789.patch.d1e299231e89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22789#discussion_r101082357
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/freeipa/default.nix b/pkgs/os-specific/linux/freeipa/default.nix
> @@ -0,0 +1,136 @@
> +{ stdenv, fetchurl, writeText, pkgconfig, autoconf, automake, kerberos,
> +  openldap, popt, sasl, curl, xmlrpc_c, ding-libs, p11_kit, gettext, nspr, nss,
> +  dirsrv, svrcore, libuuid, talloc, tevent, samba, libunistring, libverto,
> +  systemd, python2, six, ldap, dns, netaddr, netifaces, gssapi, nss-python,
> +  pyasn1, pyhbac, cffi, lxml, pki, dbus-python, cryptography, memcached, qrcode,
> +  pyusb, yubico, jre, rhino, lesscpy, bind, pythonPackages }:

please pass in either `python2` or `python2Packages`, not both.
