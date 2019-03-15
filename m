From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] postgresql: Move socket dir to /run/postgresql
Date: Fri, 15 Mar 2019 04:06:02 +0000
Message-ID: <57677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57677
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default, which is `/tmp`, has a few issues associated with it:

One being that it makes it easy for users on the system to spoof a PostgreSQL server if it's not running, causing applications to connect to their provided sockets instead of just failing to connect.

Another one is that it makes sandboxing of PostgreSQL and other services unnecessarily difficult. This is already the case if only `PrivateTmp` is used in a systemd service, so in order for such a service to be able to connect to PostgreSQL, a bind mount needs to be done from `/tmp` to some other path, so the service can access it. This pretty much defeats the whole purpose of `PrivateTmp`.

We regularly run into issues with this in the past already (one example would be https://github.com/NixOS/nixpkgs/pull/24317) and with the new systemd-confinement mode upcoming in https://github.com/NixOS/nixpkgs/pull/57519, it makes it even more tedious to sandbox services.

I've tested this change against all the postgresql NixOS VM tests and they still succeed and I also grepped through the source tree to replace other occasions where we might have /tmp hardcoded. Luckily there were very few occasions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57677
base-commit: c94005358c185d8262814a5b59b2b4185183bd95
