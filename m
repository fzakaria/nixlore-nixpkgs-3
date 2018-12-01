From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services: Switch to Type=exec wherever possible with systemd 240
Date: Sat, 01 Dec 2018 19:31:12 +0000
Message-ID: <51332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51332
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd 240` introduces a new `Type=exec`, which like `Type=simple`, but better in the sense that it communicates failures in `exec()` back to systemd, as opposed failures only in `fork()`. See

https://github.com/systemd/systemd/blob/09e5c07fbd23d098edf2e0b51fbf402f07474dae/NEWS#L5

for details.

Using `Type=exec` everywhere should mean that we can detect many issues earlier, increasing the reliability of systems built with NixOS, and in particular NixOps deployments.

This change might fix many problems I've encountered, where a new configuration first apparently activates successfully, only to crash shortly after.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51332
