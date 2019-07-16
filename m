From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2: backport fix for pyc race condition, part 2
Date: Tue, 16 Jul 2019 19:46:05 +0000
Message-ID: <64900.c511958859@nixpkgs.nixlore.dev>
In-Reply-To: <64900@nixpkgs.nixlore.dev>
References: <64900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64900#issuecomment-511958859
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRIdh Thinking more about it, could be problematic because Tensorflow will then link to its custom Python 2 library and then we'll have a conflicting Python library loaded into our usual interpreter.

EDIT: Fixable via patchelf though.
