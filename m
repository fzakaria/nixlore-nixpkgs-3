From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: godoc works as CLI, but not as HTTP server
Date: Tue, 23 Sep 2014 06:25:04 +0000
Message-ID: <4218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4218
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When run with a package argument, we get documentation printed to STDOUT, as expected. So in this case, it's able to find the packages successfully.

However, if you run with `--http=:6060` (which hosts a server on localhost:6060), and try to access /pkg/fmt, you will be greeted with an error. In this case, godoc is looking for files in the wrong directory (one directory too high), and not finding the files it expects to exist.

This is the cause of at least some of the test failures for the godoc package (which is why testing is currently turned off for this package in the go/1.3.nix derivation). I'm not sure that it's the reason for _all_ the test failures for the godoc package, but it would be nice to at least cut this down, and get closer to being able to run the full suite of tests in the derivation. I really don't like having to skip tests.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4218
