From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling glibc for aarch64 on macOS fails
Date: Mon, 27 Jan 2020 19:24:41 +0000
Message-ID: <78590.c578910370@nixpkgs.nixlore.dev>
In-Reply-To: <78590@nixpkgs.nixlore.dev>
References: <78590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78590#issuecomment-578910370
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah separateDebugInfo does not work on macOS, but we should still be able to get debug info when cross-compiling it.  Perhaps just setting `separateDebugInfo = !stdenv.buildPlatform.isDarwin` is enough here though.
