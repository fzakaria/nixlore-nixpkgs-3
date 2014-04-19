From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Need a wrapper for the system libtool on Darwin
Date: Sat, 19 Apr 2014 09:22:31 +0000
Message-ID: <2318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2318
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to create an expression for Sage on darwin, but I've run into a problem where it is expecting libtool to take a `-dynamic` argument (which `/usr/bin/libtool` does accept).  However, `stdenv` is pulling in GNU libtool, which does not have this option.

I'll see if I can prevent this requirement on the Sage side, but it would be nice if we could wrap the real libtool on Darwin, to avoid needless incompatibilities like this.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2318
