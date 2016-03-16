From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcollectdclient does not exist
Date: Wed, 16 Mar 2016 07:28:41 +0000
Message-ID: <13953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13953
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Basic info

nixpkgs branch master
## Describe your issue here

There is a collectd package and service, however, there is no separation between the collectd daemon and the collectd client library. Packages which depend on libcollectdclient must install the entire collectd daemon. A libcollectdclient package should "./configure --disable-daemon" and "make -C src/libcollectdclient/ install"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13953
