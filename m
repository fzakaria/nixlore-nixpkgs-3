From: "lihop" <lihop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shellinabox: fix ssl/tls support
Date: Sun, 28 Jun 2015 10:46:59 +0000
Message-ID: <8541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8541
X-GitHub-Login: lihop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

shellinboxd was not finding libssl.so in it's library path, so it was
falling back to ssl disabled mode. Also, the path to openssl was
hardcoded to `/usr/bin/openssl`, so shellinaboxd could not generate SSL
certificates once libssl.so was added to `LD_LIBRARY_PATH`.

I also added myself as a maintainer as I'm interested in making a module for this package and want to monitor it's health.

(sorry for the double pull requests. :frowning: I mucked up the first one and deleted the branch, but now I realise I could have just edited it in place. Lesson learned for next time).

Cheers

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8541
base-commit: c45b5aba92cc6b7d7e3602335c97a084f2ed0144
