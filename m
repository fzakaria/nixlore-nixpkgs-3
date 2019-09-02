From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libyamlcpp: Disable build & install of Google Test
Date: Mon, 02 Sep 2019 07:25:11 +0000
Message-ID: <67186.c527034199@nixpkgs.nixlore.dev>
In-Reply-To: <67186@nixpkgs.nixlore.dev>
References: <67186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67186#issuecomment-527034199
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'll see what happens with `doCheck = true` and then exclude the unit tests and the embedded gtest from installation.

*Update*:
@andir: I made some experiements and this package is not very friendly to packagers. We'd need to patchelf the unit test (including version-dependent paths to the embedded gtest version) and then manually fixup the installation to remove gtest, gmock from the different outputs. It doesn't look very maintainable to me. If it's alright with you I'd prefer if this PR fixes the immediate problem with the installed gtest which introduces header and library collisions and defer the rest to later.
