From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: 2.0.7 -> 2.2.0
Date: Sat, 31 Dec 2016 18:17:54 +0000
Message-ID: <21433.c269876526@nixpkgs.nixlore.dev>
In-Reply-To: <21433@nixpkgs.nixlore.dev>
References: <21433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21433#issuecomment-269876526
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding that flag isn't doing anything, nor is `-UCMAKE_INSTALL_RPATH` to try to unset the offending variable in the CMake build.

However, setting `LD_LIBRARY_PATH` in the wrapper did work. I pushed another commit that wiped out most of the first one; I'll rebase if necessary.
