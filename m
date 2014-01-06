From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Don't set $TZ
Date: Mon, 06 Jan 2014 16:56:30 +0000
Message-ID: <1463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1463
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that NixOS sets $TZ is annoying, because it means you need to log out to make timezone changes take effect.

I got rid of $TZ in 945849b86fe33474da569b307d7e5880877491b6, but it was brought back in 279248f6c562eb88227d22b824c9324683980b96 because apparently Java needs it. So the main issue here is that Java doesn't respect /etc/localtime (probably because it has its own timezone database).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1463
