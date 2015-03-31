From: "stephenmw" <stephenmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bash completion errors when completing systemd units
Date: Tue, 31 Mar 2015 01:38:00 +0000
Message-ID: <7096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7096
X-GitHub-Login: stephenmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have bash completion enabled: programs.bash.enableCompletion = true;

When I type "sudo systemctl status ssh[tab]" the output is:

sudo systemctl status sshFailed to list unit files: Too many levels of symbolic links
d.service

While it printed that error to stderr, it still completed the rest (d.service). Press enter and it works. The issue is just the error appearing, everything else works.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7096
