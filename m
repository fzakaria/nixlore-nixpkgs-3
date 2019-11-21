From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restarting socket units
Date: Thu, 21 Nov 2019 08:44:41 +0000
Message-ID: <73853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73853
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned in https://github.com/NixOS/nixpkgs/commit/d37458ad063b04439455fa7c54c3d2abf25a1f5a#diff-0a057d6ff3f6f83f68b859178484f4feR233,
I'd argue the current behavior of restarting sockets is wrong.

# Motivation

One of the features of socket activation [(per Lennart)](http://0pointer.de/blog/projects/socket-activated-containers.html):

> The service's IP socket stays continously connectable, no connection attempt ever fails, and all connects will be processed promptly.

# Existing behavior

If unit changes, socket is restarted along side the unit.

# Expected behavior

If unit changes, socket is not restarted.

cc @abbradar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73853
