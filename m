From: "yorickvP" <yorickvP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: container with privateNetwork fails to start if name is too long
Date: Fri, 06 Apr 2018 13:21:09 +0000
Message-ID: <38509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38509
X-GitHub-Login: yorickvP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

1. make a declarative container, with a long name ("postgres-central" is long enough)
2. set `privateNetwork = true`
3. systemd shortens the ve-interface name and the scripts then fail to find it.

There should probably be an assertion for long container names.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38509
