From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qbittorrent cannot open library libQt5Widgets.so.5
Date: Sat, 28 May 2016 20:39:52 +0000
Message-ID: <15556.c222328683@nixpkgs.nixlore.dev>
In-Reply-To: <15556@nixpkgs.nixlore.dev>
References: <15556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15556#issuecomment-222328683
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending linker flag is `-L/run/user/1000/tmp.H5vmLWA7lN/lib`. We will need to figure out why it is being inserted. None of the `-L` linker flags in that command are necessary. I don't know why this only affects some of the packages built with `qmake`.

> that folder (which ends up in the beggining of qbittorrent's rpath)

That is a **very serious security vulnerability** whether the `.so` files are located there during build or not.
