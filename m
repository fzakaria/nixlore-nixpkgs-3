From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tvheadend missing bzip2 dependency
Date: Wed, 01 Nov 2017 09:44:29 +0000
Message-ID: <31021.c341055060@nixpkgs.nixlore.dev>
In-Reply-To: <31021@nixpkgs.nixlore.dev>
References: <31021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31021#issuecomment-341055060
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Couple of things:

1. The easiest way to get the technical details is to use the ```nix-info``` script that is now part of the standard install.
2. The version detection was wrong in the past, so tvheadend thought it was ```0.0.0~unknown```.
3. ```propagatedBuildInputs``` is not the right solution but wrapping the binary is.

Fixed in af0c3fca1de900de881f19a1fae3806ea34427cc.

Proof:

```
2017-11-01 17:38:15.422 [   INFO] main: Log started
2017-11-01 17:38:15.422 [   INFO] http: Starting HTTP server 0.0.0.0:9981
2017-11-01 17:38:15.422 [   INFO] htsp: Starting HTSP server 0.0.0.0:9982
2017-11-01 17:38:15.436 [   INFO] config: backup: migrating config from 0.0.0~unknown (running 4.2.1)
2017-11-01 17:38:15.436 [   INFO] config: backup: running, output file /home/peter/.hts/tvheadend/backup/0.0.0~unknown.tar.bz2
2017-11-01 17:38:15.437 [   INFO] spawn: Executing "/nix/store/q6nivamar2h6havsq73iyhcdnfd5jw7h-gnutar-1.29/bin/tar"
2017-11-01 17:38:15.457 [   INFO] config: backup: completed
2017-11-01 17:38:15.457 [   INFO] config: loaded
```
