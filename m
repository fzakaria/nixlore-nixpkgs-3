From: "discordianfish" <discordianfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix release debs for ubuntu/debian are invalid and can't be served from debian mirrors
Date: Tue, 14 Jun 2016 15:18:20 +0000
Message-ID: <16229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16229
X-GitHub-Login: discordianfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it's possible to install the nix deb packages via `dpkg -i`, if you put it on a  debian mirror (like reprepro) all clients using it get a invalid package list. All apt operations fail with:
```
Reading package lists... Error!
E: Problem parsing dependency Conflicts
E: Error occurred while processing nix (NewVersion2)
E: Problem with MergeList /var/lib/apt/lists/foo-trusty_main_binary-amd64_Packages
E: The package lists or status file could not be parsed or opened.
```
The problem seems to be the empty Conflics: and Replaces: sections in the `control` file:
```
Package: nix
Priority: extra
Section: checkinstall
Installed-Size: 36268
Maintainer: Eelco Dolstra <eelco.dolstra@logicblox.com>
Architecture: amd64
Version: 1.12pre4685-9bdd949-1
Depends: curl,libdbd-sqlite3-perl,libsqlite3-0,libbz2-1.0,bzip2,xz-utils,libwww-curl-perl,libssl1.0.0,liblzma5
Provides: nix
Conflicts: 
Replaces: 
Description: Package created with checkinstall 1.6.2
```
If removed, the package can be used. I've tried to reproduce this result with checkinstall 1.6.2 but couldn't. So it seems like it's cause somehow by the way it's invoked by the nix builder.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16229
