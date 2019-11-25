From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: mu editor
Date: Mon, 25 Nov 2019 00:13:13 +0000
Message-ID: <73975.c557944434@nixpkgs.nixlore.dev>
In-Reply-To: <73975@nixpkgs.nixlore.dev>
References: <73975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73975#issuecomment-557944434
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started some work on this at https://github.com/das-g/nixpkgs/tree/mu-editor-init. (See [diff to NixPkgs upstream](https://github.com/das-g/nixpkgs/pull/new/mu-editor-init).)

Currently on that branch, `nix build -f . mu-editor` fails with
```
builder for '/nix/store/ip56mljhgpk4g6s3m6ni68l7g3z7kmwx-pyqtchart-5.12.drv' failed with exit code 1; last 8 log lines:
  qmakePrePhase
  unpacking sources
  unpacking source archive /nix/store/vjlyz9ih2dya2wgrvjqbin1n8ghy5v8n-PyQtChart_gpl-5.12.tar.gz
  source root is PyQtChart_gpl-5.12
  setting SOURCE_DATE_EPOCH to timestamp 1549293609 of file PyQtChart_gpl-5.12/sip/QtChart/qxyseries.sip
  patching sources
  configuring
  Error: Unable to import PyQt5.QtCore. Make sure PyQt5 is installed.
cannot build derivation '/nix/store/9pa4wpj4mfv48vp51vig85lwx5z4flgn-mu-editor-1.1.0-alpha.2.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/9pa4wpj4mfv48vp51vig85lwx5z4flgn-mu-editor-1.1.0-alpha.2.drv' failed
```

I don't really know how to continue, so feel free to pick up from there or start fresh.
