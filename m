From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QtCreator missing QML modules (empty welcome screen)
Date: Thu, 03 Sep 2015 11:00:38 +0000
Message-ID: <9629.c137408183@nixpkgs.nixlore.dev>
In-Reply-To: <9629@nixpkgs.nixlore.dev>
References: <9629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9629#issuecomment-137408183
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, there's a problem in the environment settings. This is already fixed with Qt 5.5.

@akaWolf As a workaround, you can add

```
addToSearchPath QML2_IMPORT_PATH "${qtLib.quickcontrols}/lib/qt5/qml"
```

to `postInstall` before calling `wrapProgram`.
