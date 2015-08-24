From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qtcreator: refactor for using qt54; qt4SDK, qt5SDK: commented
Date: Mon, 24 Aug 2015 18:10:39 +0000
Message-ID: <9343.c134321807@nixpkgs.nixlore.dev>
In-Reply-To: <9343@nixpkgs.nixlore.dev>
References: <9343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9343#issuecomment-134321807
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@akaWolf: Well, I don't know _your_ reasons, but I can see a reason for removing qt4SDK; qtcreator doesn't support qt4 anymore:

```
$ nix-build -A qt4SDK
these derivations will be built:
  /nix/store/lg688yq1i1sy2vndv91647vnwsk8jccn-qtsdk-3.4.2-qt-4.8.7.drv
building path(s) ‘/nix/store/9cmxrd0138b84zv3gq2kqri3phcj8dxx-qtsdk-3.4.2-qt-4.8.7’
unpacking sources
unpacking source archive /nix/store/mvkk7yy6yqq31vhvhjj5h704d9a2qbf7-qt-creator-opensource-src-3.4.2.tar.gz
source root is qt-creator-opensource-src-3.4.2
patching sources
configuring
/tmp/nix-build-qtsdk-3.4.2-qt-4.8.7.drv-0/qt-creator-opensource-src-3.4.2/qtcreator.pri:73: Unknown replace function: clean_path
Project MESSAGE: Cannot build Qt Creator with Qt version 4.8.7.
Project ERROR: Use at least Qt 5.3.1.
```

Regarding qt5SDK, I'm not sure we should remove it yet.

Btw, it's your job as a PR submitter to tell others _why_ a change is needed ;-)
