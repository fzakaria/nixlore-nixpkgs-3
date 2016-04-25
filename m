From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre does not build
Date: Mon, 25 Apr 2016 15:30:10 +0000
Message-ID: <14938.c214395947@nixpkgs.nixlore.dev>
In-Reply-To: <14938@nixpkgs.nixlore.dev>
References: <14938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14938#issuecomment-214395947
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The full error is

```
Could not find qmake configuration file linux-g++.
Error processing project file: pictureflow.pro
Error while executing: /nix/store/f50pcw9r6fsvmxgixfsqvh7l3m7yh8pl-qtbase-5.5.1-dev/bin/qmake pictureflow.pro
```

You must not _ever_ use `${qtbase.dev}/bin/qmake`, rather you _must_ use the one specified by `$QMAKE`. Are you using `qmakeHook`? That should guarantee that the correct `qmake` is first on `$PATH`.
