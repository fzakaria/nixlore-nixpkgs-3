From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt libraries shouldn't end up in system-path
Date: Sat, 28 May 2016 12:35:20 +0000
Message-ID: <15498.c222306337@nixpkgs.nixlore.dev>
In-Reply-To: <15498@nixpkgs.nixlore.dev>
References: <15498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15498#issuecomment-222306337
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Qt makes no ABI compatibility guarantees between versions.

This is actually not true anymore, see [here](https://wiki.qt.io/Qt-Version-Compatibility). I am probably remembering some long-past problems with Qt 4. They _claim_ backwards binary compatibility between minor versions, so installing input methods built with the latest Qt 5 should suffice. For statically-known dependencies, I think we should still isolate dependencies as much as possible.
