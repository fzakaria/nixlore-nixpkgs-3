From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subsurface: 4.7.2 -> 4.7.5
Date: Mon, 22 Jan 2018 11:35:24 +0000
Message-ID: <33251.c359398273@nixpkgs.nixlore.dev>
In-Reply-To: <33251@nixpkgs.nixlore.dev>
References: <33251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33251#issuecomment-359398273
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bkchr Does the map widget work for you?

I get
```
qrc:/MapWidget.qml:21: Error: Cannot assign [undefined] to QDeclarativeGeoMapType*
```
during runtime, and only a white map instead of tiles…

Not that into QT, but it seems like the type used in MapWidget.qml:21 [doesn't exist](https://github.com/qt/qtlocation/blob/2b230b0a10d898979e9d5193f4da2e408b397fe3/src/location/maps/qgeomaptype_p.h#L65)…
