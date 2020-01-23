From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtutilities: 6.0.2 -> 6.0.3
Date: Thu, 23 Jan 2020 21:40:31 +0000
Message-ID: <78338.c577889765@nixpkgs.nixlore.dev>
In-Reply-To: <78338@nixpkgs.nixlore.dev>
References: <78338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78338#issuecomment-577889765
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the major version of c++utilities/qtutilities changes you need to rebuild syncthingtray against the new version. The soname of the libraries changes in that case. Maybe your packaging system is aware of that and automatically rebuilds syncthingtray.
Building syncthingtray before updating also the libraries will fail with an obvious CMake error stating that e.g. c++utilities is too old.
