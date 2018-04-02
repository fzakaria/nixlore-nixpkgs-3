From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT version mismatch error
Date: Mon, 02 Apr 2018 12:49:35 +0000
Message-ID: <37864.c377922496@nixpkgs.nixlore.dev>
In-Reply-To: <37864@nixpkgs.nixlore.dev>
References: <37864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37864#issuecomment-377922496
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be worthwhile to file something upstream to at least nudge Qt/KDE in the right direction if there's something to make it easier?

KDE plugins actually do the right thing! KDE plugins are Qt plugins with an extra data section of embedded JSON; if a KDE plugin has the wrong version, it just isn't loaded. This only mitigates the problem, though: the program doesn't segfault, but it's still missing plugins.
