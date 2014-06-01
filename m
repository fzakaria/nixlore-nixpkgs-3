From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphite2 does not install properly on darwin
Date: Sun, 01 Jun 2014 05:14:08 +0000
Message-ID: <2800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2800
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I have been unable to figure this out, but the `libgraphite2.3.dylib` which gets build by the `graphite2` expression, when linked against anything always links as just the name `libgraphite2.3.dylib`.  I believe it is a problem with the install_name in the Graphite.cmake file, as I see conditional logic in there for darwin regarding the soname.

The end result is that several derivations fail to build with graphite2 enabled: not because graphite2 has a problem, but because they cannot find the library.  Hacking them all to explicitly refer to `${graphite2}/lib/libgraphite2.3.dylib` does not seem like a proper solution, so I'm logging this bug to track down the matter further.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2800
