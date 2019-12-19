From: "solson" <solson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] syncplay: 1.6.4 -> 1.6.4a, and upgrade dependency from Qt4 to Qt5
Date: Thu, 19 Dec 2019 18:36:47 +0000
Message-ID: <63882.c567610122@nixpkgs.nixlore.dev>
In-Reply-To: <63882@nixpkgs.nixlore.dev>
References: <63882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63882#issuecomment-567610122
X-GitHub-Login: solson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, on the other hand, looking at [other issues/PRs with the same error text](https://github.com/NixOS/nixpkgs/issues?q=qt.qpa.plugin%3A%20Could%20not%20find%20the%20Qt%20platform%20plugin), it looks like there is an explicit solution with either a Qt-specific `mkDerivation` or `wrapQtAppsHook`, so perhaps I should apply this fix before we merge.

Edit: There is also a [wiki page](https://nixos.wiki/wiki/Qt#qt.qpa.plugin:_Could_not_find_the_Qt_platform_plugin_.22xcb.22_in_.22.22) about this.
