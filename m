From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/redis: disable transparent huge pages (TLP) before starting Redis
Date: Fri, 30 Aug 2019 13:48:35 +0000
Message-ID: <67768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67768
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redis doesn't cope well with TLP and wants it disabled before the main process is started. I put the shell code into a separate systemd unit (instead of adding it to `preStart` in the existing one) because I thought it might be useful for other services with the same problem to depend on this unit and re-use it rather than everyone cooking their own soup.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67768
base-commit: d327f6a0456efa8c09d54304e06ca7377d78854b
