From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: graphite database has incorrect permissions
Date: Fri, 14 Feb 2014 13:32:28 +0000
Message-ID: <1745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1745
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `/var/db/graphite` directory seems to get created with `graphite:nogroup` permissions, with the current `HEAD` (6a95e90f27f63a49d07df59f8305773d0ddc3e7c). When I installed Graphite a while ago, I got `graphite:graphite` - using `chown` to change permissions seems to fix things.

Could this be related to the new declarative user management stuff?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1745
