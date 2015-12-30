From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cool-retro-term fails to run
Date: Wed, 30 Dec 2015 16:27:10 +0000
Message-ID: <12027.c168028364@nixpkgs.nixlore.dev>
In-Reply-To: <12027@nixpkgs.nixlore.dev>
References: <12027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12027#issuecomment-168028364
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qmltermwidget` isn't installing its QML files into the correct prefix. QML stuff should go into `$out/lib/qt5/imports` and QML2 stuff should go into `$out/lib/qml`, but `qmltermwidget` puts everything into `$out/lib/qml`. Since the files are in the wrong location, they aren't picked up by `makeQtWrapper`.
