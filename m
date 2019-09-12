From: "ralight" <ralight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libwebsockets 3.2.0 breaks Mosquitto
Date: Thu, 12 Sep 2019 15:04:47 +0000
Message-ID: <68588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68588
X-GitHub-Login: ralight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libwebsockets 3.2.0 changed its behaviour in a way that breaks all versions of Mosquitto that use websockets, resulting in incoming connections being intermittent and very slow. It is fixed in their repository and will be in the next release presumably, but for now 3.2.0 is no good.

If Mosquitto is the only other package using libwebsockets, I would suggest downgrading to 3.1.0, which behaves fine. Mosquitto 1.6.5, which should be released today, will refuse to compile with libwebsockets 3.2.0.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/68588
