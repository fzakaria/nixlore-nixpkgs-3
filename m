From: "lseppala" <lseppala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix rebooting containers where resolv.conf is a symlink
Date: Fri, 27 Feb 2015 17:35:09 +0000
Message-ID: <6591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6591
X-GitHub-Login: lseppala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If resolv.conf is a symlink within a container (as is the case if the container uses `systemd-resovled`), `cp -f`will fail due to resolv.conf being a dangling symlink. The correct invocation should be `cp --remove-destination`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6591
base-commit: b6f26346e2be28d371851cd17250de488f51c3cf
