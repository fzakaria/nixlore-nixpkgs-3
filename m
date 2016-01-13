From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sddm : QtQuick is not installed
Date: Wed, 13 Jan 2016 14:08:31 +0000
Message-ID: <12132.c171300958@nixpkgs.nixlore.dev>
In-Reply-To: <12132@nixpkgs.nixlore.dev>
References: <12132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12132#issuecomment-171300958
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I have a strange race condition which haunts me to this day -- sometimes sddm gives me a black screen with a cursor, workarounded by setting autorun = false and starting it by myself.

I haven't seen this, but I usually run the KDE theme, which takes longer to load.

One thing that jumps out at me is that `display-manager.service` is _not_ instructed to wait for `systemd-logind.service`. Even if that is not the cause of your issue, it is probably not correct.
