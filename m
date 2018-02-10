From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] move texstudio from qt4 to qt5
Date: Sat, 10 Feb 2018 20:05:13 +0000
Message-ID: <34794.c364686454@nixpkgs.nixlore.dev>
In-Reply-To: <34794@nixpkgs.nixlore.dev>
References: <34794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34794#issuecomment-364686454
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34794&attempt_id=a2dd999c-a2ab-4537-8311-a7010d85b229)

Partial log (click to expand)
```
                                ^~~~~~
bookmarks.cpp: In member function 'void Bookmarks::updateLineWithBookmark(int)':
bookmarks.cpp:162:5: warning: this 'if' clause does not guard... [-Wmisleading-indentation]
     if(!dlh)
     ^~
bookmarks.cpp:164:2: note: ...this statement, but the latter is misleadingly indented as if it is guarded by the 'if'
  QList<QListWidgetItem *> lst = bookmarksWidget->findItems(text, Qt::MatchStartsWith);
  ^~~~~
builder for '/nix/store/6slmgjqczg5bym7vn4zndmsgxfxpjw0r-texstudio-2.12.6.drv' failed with exit code 2
error: build of '/nix/store/6slmgjqczg5bym7vn4zndmsgxfxpjw0r-texstudio-2.12.6.drv' failed
```
