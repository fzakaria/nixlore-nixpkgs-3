From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't let Qt require a minimum kernel of 3.17+ (even if we're building against headers satisfying that requirement)
Date: Wed, 16 May 2018 00:40:47 +0000
Message-ID: <40577.c389358381@nixpkgs.nixlore.dev>
In-Reply-To: <40577@nixpkgs.nixlore.dev>
References: <40577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40577#issuecomment-389358381
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm confused. The code at http://code.qt.io/cgit/qt/qtbase.git/tree/src/corelib/io/qfilesystemengine_unix.cpp?h=dev first tries `renameat2` and then if that fails due to not being supported, falls back to the same code that would be executed if `renameat2` was disabled at compile time. What does strace say for that `renameat2` call?
