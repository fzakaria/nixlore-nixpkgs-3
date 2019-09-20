From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Easy wins for the `mono` closure size
Date: Fri, 20 Sep 2019 10:46:18 +0000
Message-ID: <69146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69146
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Splitting dev outputs from some dependencies

libgdiplus does not have a "dev" output, and drags in many development libs unnecessarily: cairo-dev, mesa-dev, etc. That's ~300MB saved.

## Re-enabling stripping

dontStrip was added to the mono package in 2010, mentioning that stripping breaks mcs --version. As far as I can tell, this is not true anymore, and from my testing nothing seems to break when stripping. That's another ~300MB saved.

## Splitting out the runtime

The mono package currently contains both the mono runtime and a bunch of development tools. In order to reduce closure size it would be nice to see this package split up.

As an example, anyone who installs steam currently gets a transitive dep to a 32 bit python2.7 on their system because of the "mono-heapviz" script.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69146
