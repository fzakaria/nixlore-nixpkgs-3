From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Trying to package Manager.io
Date: Sun, 29 Oct 2017 11:44:01 +0000
Message-ID: <30926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30926
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to package Manager which is built ontop of Mono.

They are now distributing versioned debian archives. It's debian information is:
```
[nix-shell:~/Projects/manager]$ dpkg -I ./Manager.deb 
 new debian package, version 2.0.
 size 8167230 bytes: control archive=1586 bytes.
     561 bytes,    13 lines      control              
    2440 bytes,    31 lines      md5sums              
 Package: manager-accounting
 Version: 17.10.66
 Architecture: amd64
 Maintainer: Lubos Hasko <lubos@luboshasko.com>
 Installed-Size: 19790
 Depends: libc6 (>= 2.14), mono-runtime, libmono-system-xaml4.0-cil, mono-devel, libgtk2.0-cil-dev, libwebkit1.1-cil
 Section: misc
 Priority: extra
 Homepage: http://www.manager.io/
 Description: Accounting software
  Manager is free accounting software for Ubuntu. It features an intuitive
  and innovative user interface with modules such as cashbook, invoicing,
  receivables, payables, taxes and comprehensive financial reports.
```
It relies on the mono-runtime and mono-devel, which I think is provided by `mono` package, and the `libgtk2.0-cil-dev` which I think is supplied by `gtk-sharp-2_0`. However the other dependencies, I'm not sure about. That is `libmono-system-xaml4.0-cil`, and `libwebkit1.1-cil`. I think the `libwebkit1.1-cil` should be provided by a `webkit-sharp` package, but nobody has done this yet.

My only reference for how to do this would be: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/tomboy/default.nix

But I'm not sure how difficult it is to get libwebkit-sharp packaged since libwebkit doesn't even exist in nixpkgs at the moment?

Is the xaml dependency available as well, or already part of the mono package?

Also what's the difference between `*-sharp` packages and `dotnetPackages.*` packages?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30926
