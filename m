From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deepin.dde-kwin: init at 5.0.0
Date: Tue, 22 Oct 2019 12:26:17 +0000
Message-ID: <71614.c544937225@nixpkgs.nixlore.dev>
In-Reply-To: <71614@nixpkgs.nixlore.dev>
References: <71614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71614#issuecomment-544937225
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building locally is failing due to a dependence (`qt5dxcb-plugin`) that fails to build:

```
[...]
cp: missing destination file operand after 'platformplugin/libqt5xcbqpa-dev/5.12.5/'
Try 'cp --help' for more information.
note: keeping build directory '/tmp/nix-build-qt5dxcb-plugin-5.0.1.drv-1'
builder for '/nix/store/76m40p6jdi9bi89p7lnyrarwdjjmiaiv-qt5dxcb-plugin-5.0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/aapb9g8s7309h1pky72myssgi0aly7g2-qt5integration-0.3.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mf5k4njhg4a316g37fkkki491pgvn8jl-dde-kwin-5.0.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/mf5k4njhg4a316g37fkkki491pgvn8jl-dde-kwin-5.0.0.drv' failed
```
