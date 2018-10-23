From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: http-parser: build fails on Darwin
Date: Tue, 23 Oct 2018 19:03:47 +0000
Message-ID: <48804.c432378211@nixpkgs.nixlore.dev>
In-Reply-To: <48804@nixpkgs.nixlore.dev>
References: <48804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48804#issuecomment-432378211
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We use clang instead of Xcode with nix which the detection from gyp can't handle. We've patched this in a few places since all the build usually needs is a compiler, but using `xcbuild` could also work and might be an easier solution.
