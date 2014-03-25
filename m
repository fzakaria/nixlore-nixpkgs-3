From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Add mps 1.113.0, fix usage of Sleepycat license
Date: Tue, 25 Mar 2014 02:25:13 +0000
Message-ID: <2028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2028
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MPS is the "Memory Pool System", a Garbage collection and memory management library from Ravenbrook.

MPS is traditionally used 'inline' without an autoconf-packaged distribution, but this package also installs its telemetry tools and debugging libraries, which are quite useful in practice for client applications.

MPS is under the Sleepycat license (and dually a commercial license). So I took the time to add it to `licenses.nix` and fixed up the uses of it. `ike` and `db` were the only other packages I could find, which I fixed to use sleepycat instead.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2028
base-commit: c814dab2eeb97c15f4a309e69435988fc3e65c6a
