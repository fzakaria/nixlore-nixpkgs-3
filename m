From: "thinkpad20" <thinkpad20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Liblapack atlas dependency optional
Date: Thu, 28 May 2015 17:13:30 +0000
Message-ID: <8042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8042
X-GitHub-Login: thinkpad20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Requires #8023.

This solves an annoying issue I was facing, which is that in order to build liblapack, a relatively light-weight dependency, it was necessary to build atlas, a behemoth of a dependency. It also means that in order to build atlas with liblapack support (as is necessary to get it to take with numpy on OSX -- which will be an upcoming pull req), it was necessary to build it _twice_, once without liblapack, and then building liblapack, and then building it again. Yeesh!

Also, I consolidated the two virtually identical .nix files for liblapack into one. The only difference seemed to be version, and this makes it easier to have changes on one reflected in the other.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8042
base-commit: 0761f81da71fc6a940c7f51129b6c7717db78e87
