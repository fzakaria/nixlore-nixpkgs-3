From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 13:06:01 +0000
Message-ID: <12132.c171284532@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171284532
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch pushed to the `master`, thanks. Meanwhile I cannot reproduce `QIODevice` problem at all -- login works nicely for me.

If that helps: I have `services.xserver.desktopManager.xfce` enabled. Also I have a strange race condition which haunts me to this day -- sometimes `sddm` gives me a black screen with a cursor, workarounded by setting `autorun = false` and starting it by myself. _Maybe_ this also affects you -- try setting `services.xserver.autorun = false` and doing `systemctl start display-manager`.

Sadly, I've found no clues in logs about this problem -- if somebody has any ideas, please share.
