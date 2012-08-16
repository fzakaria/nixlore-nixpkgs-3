From: "noahl" <noahl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing dependency in groff
Date: Thu, 16 Aug 2012 21:33:26 +0000
Message-ID: <106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106
X-GitHub-Login: noahl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I tried to install groff, the builder failed and complained that the program 'makeinfo' was missing.

Then I tried installing the 'texinfo' package and building again. Magically, it worked! I believe two things are happening: 1) the groff package has an undeclared dependency and 2) it is not being built with proper isolation, for whatever reason.

I'm building on OS X 10.6.8.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/106
