From: "PkmX" <PkmX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support user-defined cgroups in NixOS
Date: Fri, 28 Feb 2014 16:25:10 +0000
Message-ID: <1854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1854
X-GitHub-Login: PkmX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally we should be able to declare cgroups in Nix (in a way similar to `cgconfig.conf (5)`) and probably reuse`cgconfigparser` to setup the cgroup filesystem, and also support the `cgrulesengd` daemon which distributes processes to cgroups automatically.

This should be an easy task and has some fairly useful use cases, such as being to able to limit affinity/memory usage per user (as opposed `ulimit` which is per process).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1854
