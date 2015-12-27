From: "angus-g" <angus-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add Caddy and its NixOS module
Date: Sun, 27 Dec 2015 21:38:34 +0000
Message-ID: <11987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11987
X-GitHub-Login: angus-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really think this is in a state to be merged right now, so I'm looking for comments. Adding Caddy itself is straightforward enough, as it's just a Go package with an accompanying binary. Turning that into a service is more tricky since we can't use capabilities and Caddy can't drop privileges. I've written this "capwrap" wrapper that's able to use Linux 4.3+ ambient capabilities to apply cap_net_bind_service to an execve()'d process without requiring any capabilities/setuid on the binary itself. It feels a little bit hacky, but it also works fine for me.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11987
base-commit: 76ad245b8ed363019e00ebdd848f97e37a487337
