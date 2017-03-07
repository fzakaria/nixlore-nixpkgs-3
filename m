From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt Creator can't locate Qt libraries
Date: Tue, 07 Mar 2017 18:56:07 +0000
Message-ID: <23562.c284820252@nixpkgs.nixlore.dev>
In-Reply-To: <23562@nixpkgs.nixlore.dev>
References: <23562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23562#issuecomment-284820252
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SaffronSnail: If you cannot select a "Qt Quick Controls 2" project, then there may be something else going on in your setup. I'm at least able to select / create such a probject and build it, but when trying to run it I get error.

You might want to (re)move ~/.config/Trolltech*, ~/.config/QtProject* to ensure no stale paths are being picked up. Also, unless you run "NIX_PROFILES= qtcreator", qt will also pick up modules from the profiles. Just FYI.
