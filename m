From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt5.qtwebengine is broken on macOS
Date: Tue, 31 Dec 2019 00:24:34 +0000
Message-ID: <76715.c569835515@nixpkgs.nixlore.dev>
In-Reply-To: <76715@nixpkgs.nixlore.dev>
References: <76715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76715#issuecomment-569835515
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure, `anki` depends on `qtwebengine`. Realistically, your best bet for now is to just use anki from an old version of nixpkgs.

You see, `qt5.qtwebengine` doesn't have a darwin maintainer. I think, I was the last person to fix it around last January. The problem is that it's hard to keep up with all the updates. Every "minor" Qt version bump brings serious breaking changes for `qtwebengine` on darwin (like they might not even support our version of SDK anymore...). To make things worse we port all those bumps to the stable branch, so it quickly breaks there too.
