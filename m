From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qscintilla: 2.9.4 -> 2.11.2 and sqlitebrowser: 3.11.2
Date: Tue, 19 Feb 2019 21:32:01 +0000
Message-ID: <56034.c465318848@nixpkgs.nixlore.dev>
In-Reply-To: <56034@nixpkgs.nixlore.dev>
References: <56034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56034#issuecomment-465318848
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all thanks a lot for your work! I just checked out your branch and tested the changes. I noticed the following things:

* `sqlitebrowser` broke with a QT plugin failure at startup. I already pushed a fix. I observed the same issue with `tora`, I'll push a fix for this as well, but rebuilds of it take a bit.
* The qt4 variant of qscintilla currently fails to build.
* I currently don't see, how the `arpack` bump is related to the `qscintilla` update and probably out of scope, but I may be missing something.

Regarding the broken darwin build: I don't own Apple hardware, so I doubt that I'll be helpful there. IMHO it was right to mark the build as broken on darwin for now, I'd keep that as-is unless a darwin user wants to investigate :)
