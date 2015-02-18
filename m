From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Updated fcgiwrap's systemd unit to match upstream version.
Date: Wed, 18 Feb 2015 18:33:05 +0000
Message-ID: <6440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6440
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current `fcgiwrap` doesn't start on my system because of the following error: `Failed to bind: Address already in use`.
I found that upstream provides a systemd [service](https://github.com/gnosek/fcgiwrap/blob/master/systemd/fcgiwrap.service) and [socket](https://github.com/gnosek/fcgiwrap/blob/master/systemd/fcgiwrap.socket) so I basically aligned nixos with respect to them, and it fixed my issue (provided user/group permissions are set correctly).
There's a small regression though: the module used to allow any kind of socket, while this new version only allows unix sockets.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6440
base-commit: a9e4fc1079d86877ca51f597f2a667a8c6a5f92d
