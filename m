From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix build
Date: Sun, 20 Aug 2017 14:21:20 +0000
Message-ID: <28421.c323587945@nixpkgs.nixlore.dev>
In-Reply-To: <28421@nixpkgs.nixlore.dev>
References: <28421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28421#issuecomment-323587945
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, some builds only use qmake to find certain paths and not to do the actual build; possibly that is happening here.

The strange thing is that `rstudio`'s cmake file only want `QT_QMAKE_EXECUTABLE` to be set to some value and don't care if there is actually a `qmake` executable in the given path.
However, since it builds fine and its `rstudio` executable runs correctly, I think it can be kept as is.

Edit: I mean, the second change in this commit is not necessary to make `rstudio` build and work correctly.
