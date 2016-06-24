From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: librsvg is behind release
Date: Fri, 24 Jun 2016 13:16:33 +0000
Message-ID: <16474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16474
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to debug why enlightenment isn't showing audacious's .desktop svg icon, I noticed librsvg is somewhat behind release. Specifically, master has it at 2.40.9 which dates back to 2015-03-27 while the latest release is 2.40.16. 2016-06-09.

Unfortunately, the dependency tree is quite extensive so I haven't been able to build and verify if that's the cause of the bug.

Edit: Other packages that use librsvg to render SVGs (nautilus) work fine. Additionally there been a dozen EFL commits regarding svg support in the last couple of weeks ( https://git.enlightenment.org/core/efl.git/log/?id=3ce7aee940ac3dc0c1c38bd99efd08f5ab045da0&qt=grep&q=svg ) so my original concern was almost certainly upstream.

Regardless, the package is due for an update.
### Steps to reproduce

Compare https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/librsvg/default.nix to http://ftp.gnome.org/pub/GNOME/sources/librsvg/2.40/ .
### Note

Originally I filled this issue erroneously thinking the version was 2.9, dating back to 2009...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16474
