From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [RFC] libssl abstraction, default to libressl instead of openssl
Date: Sun, 18 Oct 2015 22:17:14 +0000
Message-ID: <10468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10468
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a RFC to add a generic libssl attribute to depend on an openssl compatible libssl implementation. Also, this changes the default libssl implementation to libressl.

Some software doesn't work yet with libressl, so there are some hardcoded dependencies on openssl where I stumbled on problems, but not all packages were tested. My laptop and some service VMs are working flawlessly. This is a work in progress.

Currently, libssl also includes libcrypto and the openssl utility (both included in libressl) but this could also be split out if needed.

I'd like some feedback if this change is welcome or if you prefer to add this in another way.

Side note: The libressl folks are working on a new TLS API called libtls, thus the choice to name the old API libssl (which is also the actual name of the library in question), which is already available in libressl today: http://www.openbsd.org/papers/libtls-fsec-2015/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10468
base-commit: 947fdd6b7e7f9281bad024331f242e26bdc68916
