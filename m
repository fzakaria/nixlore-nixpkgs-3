From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] Remove huge packages
Date: Sun, 30 Dec 2018 23:11:22 +0000
Message-ID: <53092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53092
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I'm going through some of the larger files in the Nixpkgs repo. Some of these may still be used by people, but their data files are taking up a lot of space.

Removes:

- codimd (680K)
- remarkjs (broken, 116K)
- ue4 (unfree, broken, 468K)

Also:

- Gets rid of herqq's gcc6.patch (unused, 56K)
- Remove data files from pharo vm (72K)

Let me know if anyone is relying on these to work. This gets about 1.5M from the nixpkgs which is a about 1% of total repo space.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53092
base-commit: 15681afe9caa3b54d14f2392c817bf657c0aa4be
