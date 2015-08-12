From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Official nagios plugins package: check_sensors not wrapped correctly
Date: Wed, 12 Aug 2015 14:15:13 +0000
Message-ID: <9219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9219
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The check_sensors package depends on lm_sensors (which is available but not shown as a dependency for the nagiosPluginsOfficial package). However, the check_sensors script itself isn't wrapped properly:

```
#! /nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash

PATH=/bin:/sbin:/usr/bin:/usr/sbin:/usr/local/bin:/usr/local/sbin
PROGNAME=`basename $0`
PROGPATH=`echo $0 | sed -e 's,[\\/][^\\/][^\\/]*$,,'`
REVISION="2.0.3"

. $PROGPATH/utils.sh
```

This doesn't get very far ... :)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9219
