From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoneminder is missing a number of Perl dependencies to properly support ONVIF probing
Date: Sat, 16 Feb 2019 03:36:20 +0000
Message-ID: <55869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55869
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

ZoneMinder upstream has decided to only check for a few perl dependencies at build-time but then a truck load of others are run-time required which makes things fail only when you try to auto-probe an ONVIF camera. For that to work, we need a number of additional packages added.

The list of packages: https://github.com/ZoneMinder/zoneminder/blob/master/distros/debian/control#L33-L53

### Steps to reproduce

1. Launch ZoneMinder
2. Add a new camera
3. Click "ONVIF" at the top-right to probe

There's a lot of packages to go through, so if someone feels like jumping in, that would be awesome. I'll otherwise get to it later.

Cc: @amazari

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55869
