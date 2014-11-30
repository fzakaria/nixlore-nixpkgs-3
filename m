From: "cillianderoiste" <cillianderoiste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] almir: pin the sqlalchemy version used by zope.sqlalchemy to 8
Date: Sun, 30 Nov 2014 12:07:02 +0000
Message-ID: <5189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5189
X-GitHub-Login: cillianderoiste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise, sqlalchemy 9 is used which triggers iElectric/almir#61
pinning it to 7 caused a build error. This does mean that both versions
are on the PYTHONPATH, but it seems to work.

@iElectric what do you think?

EDIT:
I've also set postgresql:///bacula as the default sqlalchemy_engine_url which should work out of the box.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5189
base-commit: c981f755a01be782997a1357626d044c9b0298aa
