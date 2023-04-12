From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: anki: "Segmentation fault: 11" on macOS
Date: Wed, 12 Apr 2023 10:37:19 +0000
Message-ID: <40956.c1505049270@nixpkgs.nixlore.dev>
In-Reply-To: <40956@nixpkgs.nixlore.dev>
References: <40956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40956#issuecomment-1505049270
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the anki package (https://github.com/NixOS/nixpkgs/pull/221229), and now it doesn't even build on macOS at all :grimacing: 

Anki these days uses "qtwebengine" to render basically everything, and, well, I believe both qt5's and qt6's qtwebengine are broken (see https://github.com/NixOS/nixpkgs/issues/183383 for qt5, I don't know that there's an issue for qt6's).

Once nixpkg's qtwebengine builds on macOS, it's possible anki will work, but the first step is qtwebengine.
