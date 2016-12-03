From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gopenvpn: init at 0.8
Date: Sat, 03 Dec 2016 11:44:45 +0000
Message-ID: <20859.c264634328@nixpkgs.nixlore.dev>
In-Reply-To: <20859@nixpkgs.nixlore.dev>
References: <20859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20859#issuecomment-264634328
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came up with the following solutions, which compiles fine without hacks:

```
{ stdenv, fetchFromGitHub,
  pkgconfig, autoreconfHook, automake111x,
  glib, gtk2, gnome2, dbus_glib, gmime, libnotify, libgnome_keyring,
  openssl, cyrus_sasl, gnonlin, sylpheed, gob2, libglade, polkit, openvpn,
  makeWrapper, pkexecPath ? "/var/setuid-wrappers/pkexec" }:

stdenv.mkDerivation rec {
  rev = "2b9285f1ea2d11434b8ee8e10d937b2ea5285b63";
  version = "0.8";
  name = "gopenvpn-${version}";

  src = fetchFromGitHub {
    inherit rev;
    owner = "proteansec";
    repo = "gopenvpn";
    sha256 = "0pkdravr5wm7phdr2rd1rx1ry4dpwkrf0hv7wi99n4ywsl5jqwq8";
  };

  buildInputs = [ glib gtk2 dbus_glib gmime libnotify libgnome_keyring openssl cyrus_sasl gnonlin sylpheed gob2
                  libglade polkit pkgconfig automake111x autoreconfHook openvpn makeWrapper ];

  #  > gopenvpn.c:978:10: error: format not a string literal and no format arguments [-Werror=format-security]
  hardeningDisable = [ "format" ];

  configureFlags = ["--with-pkexec=${pkexecPath}"];

  meta = with stdenv.lib; {
    description = "Graphical front-end for OpenVPN";
    homepage = "http://gopenvpn.sourceforge.net/";
    license = "GPL";
    platforms = platforms.unix;
    maintainers = [ maintainers.eleanor ];
  };
}
```

However I have no openvpn profile to test it.
