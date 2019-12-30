From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[bisected]_Locale_broken_with_nixpkgs_on_Fedora_{29?= =?utf-8?q?=E2=80=A631}?=
Date: Mon, 30 Dec 2019 09:50:09 +0000
Message-ID: <60414.c569629329@nixpkgs.nixlore.dev>
In-Reply-To: <60414@nixpkgs.nixlore.dev>
References: <60414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60414#issuecomment-569629329
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fwiw the problem persists in 19.09. Mutt is practically unusable.

> What does $LOCALE_ARCHIVE points to in your case?

It is empty / undefined.

As mentioned above, this happens using nixpkgs on Fedora where
there is no ``/run/current-system``. There exists a system ``locale-archive``
but

    $ LOCALE_ARCHIVE=/usr/lib/locale/locale-archive mutt

does not fix the issue nor does

    $ LOCALE_ARCHIVE=/nix/store/0lyi1vqhccvglrn2byvk3qa46isc4vd0-glibc-locales-2.27/lib/locale/locale-archive

with any of the glibc related paths in the nix store.
