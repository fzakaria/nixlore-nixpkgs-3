From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: DEs probably shouldn't link `/share`
Date: Sat, 22 Sep 2018 16:55:04 +0000
Message-ID: <47173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47173
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
A lot of the DEs (gnome, lumina, lxqt, mate, plasma5) put `/share` into `environment.pathsToLink`. While this is a reasonable thing to want, really the responsibility for linking relevant paths should belong with modules associated with those paths. e.g. the SDDM modules should link `/share/sddm`. DEs should only link for the applications they're responsible for (e.g. all the KDE apps in plasma5). 

As it is, if a package only works properly because it's covered by the blanked linking of `/share`, it won't work in a DE that doesn't do this or without a DE. So it masks problems.

However, getting rid of it may be painful as it will likely reveal many such problems.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47173
