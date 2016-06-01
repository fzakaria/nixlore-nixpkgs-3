From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spaceFM's su, sudo and sudo
Date: Wed, 01 Jun 2016 14:24:30 +0000
Message-ID: <15758.c223008602@nixpkgs.nixlore.dev>
In-Reply-To: <15758@nixpkgs.nixlore.dev>
References: <15758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15758#issuecomment-223008602
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To summarize and clarify, for NisOX 16.03:

```
{ pkgs, fetchFromGitHub, stdenv, gtk3, udev, desktop_file_utils, shared_mime_info
, intltool, pkgconfig, wrapGAppsHook, ffmpegthumbnailer, jmtpfs, ifuse, lsof, udisks
, hicolor_icon_theme, adwaita-icon-theme }:

stdenv.mkDerivation rec {
  name = "spacefm-${version}";
  version = "1.0.4";

  src = fetchFromGitHub {
    owner = "IgnorantGuru";
    repo = "spacefm";
    rev = "${version}";
    sha256 = "1jywsb5yjrq4w9m94m4mbww36npd1jk6s0b59liz6965hv3xp2sy";
  };

  configureFlags = [
    "--with-bash-path=${stdenv.shell}"
    #"--with-preferable-sudo=${pkgs.gksu}/bin/gksu"
  ];

  preConfigure = ''
    configureFlags="$configureFlags --sysconfdir=$out/etc"
  '';

  postInstall = ''
    rm -f $out/etc/spacefm/spacefm.conf
    ln -s /etc/spacefm/spacefm.conf $out/etc/spacefm/spacefm.conf 
  '';

  buildInputs = [ gtk3 udev desktop_file_utils shared_mime_info intltool pkgconfig wrapGAppsHook ffmpegthumbnailer jmtpfs ifuse lsof udisks ];

  meta = with stdenv.lib;  {
    description = "A multi-panel tabbed file manager";
    longDescription = ''
      Multi-panel tabbed file and desktop manager for Linux
      with built-in VFS, udev- or HAL-based device manager,
      customizable menu system, and bash integration
    '';
    homepage = http://ignorantguru.github.io/spacefm/;
    platforms = platforms.linux;
    license = licenses.gpl3;
    maintainers = with maintainers; [ jagajaga obadz ];
  };
}
```

And for the 1.0.5 version at master:

```
{ pkgs, fetchFromGitHub, stdenv, gtk3, udev, desktop_file_utils, shared_mime_info
, intltool, pkgconfig, wrapGAppsHook, ffmpegthumbnailer, jmtpfs, ifuse, lsof, udisks
, hicolor_icon_theme, adwaita-icon-theme }:

stdenv.mkDerivation rec {
  name = "spacefm-${version}";
  version = "1.0.5";

  src = fetchFromGitHub {
    owner = "IgnorantGuru";
    repo = "spacefm";
    rev = "${version}";
    sha256 = "06askkrwls09d1x382zjrmnvcm0ghfgz4cms2qbhdkazfyy0ff65";
  };

  configureFlags = [
    "--with-bash-path=${stdenv.shell}"
    #"--with-preferable-sudo=${pkgs.gksu}/bin/gksu"
  ];

  preConfigure = ''
    configureFlags="$configureFlags --sysconfdir=$out/etc"
  '';

  postInstall = ''
    rm -f $out/etc/spacefm/spacefm.conf
    ln -s /etc/spacefm/spacefm.conf $out/etc/spacefm/spacefm.conf 
  '';

  buildInputs = [ gtk3 udev desktop_file_utils shared_mime_info intltool pkgconfig wrapGAppsHook ffmpegthumbnailer jmtpfs ifuse lsof udisks ];

  meta = with stdenv.lib;  {
    description = "A multi-panel tabbed file manager";
    longDescription = ''
      Multi-panel tabbed file and desktop manager for Linux
      with built-in VFS, udev- or HAL-based device manager,
      customizable menu system, and bash integration
    '';
    homepage = http://ignorantguru.github.io/spacefm/;
    platforms = platforms.linux;
    license = licenses.gpl3;
    maintainers = with maintainers; [ jagajaga obadz ];
  };
}
```

The user can then add the following in his _configuration.nix_:

```
environment.etc."spacefm/spacefm.conf" = {
  mode = "0644";
  text = ''
    # spacefm.conf
    # This file affects all users of SpaceFM on this system.

    # Documentation: /usr/share/doc/spacefm/spacefm-manual-en.html#programfiles-etc
    # http://ignorantguru.github.io/spacefm/spacefm-manual-en.html#programfiles-etc

    # tmp_dir must be a root-protected user-writable dir like /tmp
    # ALL users must be able to write to this dir.
    # tmp_dir must NOT contain spaces or special chars - keep it simple
    tmp_dir=/tmp

    # Specify an absolute path to an additional terminal su or sudo program:
    terminal_su=${pkgs.sudo}/bin/sudo

    # Specify an absolute path to an additional graphical su program:
    graphical_su=${pkgs.gksu}/bin/gksu
  '';
};
```

But it's not mandatory. So, there's no explicit runtime dependencies on sudo or gksu.
While we're at it, https://github.com/NixOS/nixpkgs/issues/183 was also addressed.
