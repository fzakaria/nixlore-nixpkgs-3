From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] taglib-extras: make taglib-extras work with taglib > 1.9
Date: Fri, 25 Dec 2015 12:59:44 +0000
Message-ID: <11947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11947
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the current taglib_extras code uses STRLESS to compare versions, this fails because the current version 1.10 is STRLESS then the minimum version 1.6.
I replace the comparison with VERSION_LESS which works as intended.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11947
base-commit: 6878b2b21ded9e29e55ea7a3c564715877692e58
