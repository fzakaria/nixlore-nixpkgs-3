From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] graphite service: store PID files under /run
Date: Sun, 29 Nov 2015 13:21:35 +0000
Message-ID: <11344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11344
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The advantage of putting the PID file under the ephemeral /run is that when the machine crashes /run gets cleared allowing graphite to start once the machine is rebooted. 

We also set the [PIDFile](http://www.freedesktop.org/software/systemd/man/systemd.service.html#PIDFile=) systemd option so that systemd knows the correct PID and enables systemd to remove the file after service shut down.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11344
base-commit: 8d62b2b8fa9a2b4171ad3bab1f665cf1917cd1d4
