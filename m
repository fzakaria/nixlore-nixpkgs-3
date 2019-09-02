From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 3.47.0 -> 3.47.1
Date: Mon, 02 Sep 2019 11:44:48 +0000
Message-ID: <67937.c527117361@nixpkgs.nixlore.dev>
In-Reply-To: <67937@nixpkgs.nixlore.dev>
References: <67937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67937#issuecomment-527117361
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure the `calibre-edit-ebook` rename is entirely neccessary but otherwise this update looks good

`calibre-edit-book` is the app ID of the ebook editor. Before the change the app icon wasn't shown under Wayland (see https://community.kde.org/Guidelines_and_HOWTOs/Wayland_Porting_Notes#Application_Icon).

Interestingly the [upstream filename](https://github.com/kovidgoyal/calibre/blob/fab8c8f2d4d8c0c1b2046c2fbfd204189191c4c5/src/calibre/linux.py#L870) is `calibre-ebook-edit.desktop`, which should also be problematic (I haven't tested it to confirm). It wouldn't surprise me if it's just never been tested under Wayland - lots of apps have similar misconfigurations.
