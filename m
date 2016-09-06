From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] container: Increase startup timeout
Date: Tue, 06 Sep 2016 22:54:01 +0000
Message-ID: <18377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18377
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

on master and release-16.09 the container tests fail for strange reasons. maybe waiting a bit longer for the container to start is not the solution but brings us forward in diagnosis of the problem

---

Waiting for the whole container should be longer than waiting for a
single service.

But now I just want to have a chance to see why the containers systemd
even thinks it should wait for dev-vda.device…

---
GitHub: https://github.com/NixOS/nixpkgs/pull/18377
base-commit: 4d29dcccda0a7870a9a8c2d0daf6fb9846eaf8ec
