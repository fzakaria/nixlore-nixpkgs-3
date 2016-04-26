From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Python: Use pypi mirror for all PyPI packages
Date: Tue, 26 Apr 2016 12:00:22 +0000
Message-ID: <15001.patch.0da98fd2729e@nixpkgs.nixlore.dev>
In-Reply-To: <15001@nixpkgs.nixlore.dev>
References: <15001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15001/commits/0da98fd2729e2ceeef2cb2e3b87bbcd9d2555838
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/python.md            |   14 +-
 pkgs/applications/misc/electrum/default.nix   |    2 +-
 pkgs/applications/misc/khal/default.nix       |    2 +-
 pkgs/applications/misc/pitz/default.nix       |    2 +-
 pkgs/applications/science/spyder/default.nix  |    2 +-
 .../bugseverywhere/default.nix                |    2 +-
 .../window-managers/i3/pystatus.nix           |    2 +-
 pkgs/development/arduino/ino/default.nix      |    2 +-
 pkgs/development/compilers/julia/git.nix      |    2 +-
 .../python-modules/buildout-nix/default.nix   |    2 +-
 .../python-modules/h5py/default.nix           |    2 +-
 .../python-modules/matplotlib/default.nix     |    2 +-
 .../python-modules/pycrypto/default.nix       |    2 +-
 .../python-modules/setuptools/default.nix     |    2 +-
 .../python-modules/tables/default.nix         |    2 +-
 .../python-modules/yolk/default.nix           |    2 +-
 .../build-managers/buildbot-slave/default.nix |    2 +-
 .../tools/build-managers/buildbot/default.nix |    2 +-
 .../tools/devpi-client/default.nix            |    2 +-
 pkgs/servers/matrix-synapse/default.nix       |    2 +-
 pkgs/tools/admin/cli53/default.nix            |    2 +-
 pkgs/tools/admin/salt/default.nix             |    2 +-
 pkgs/tools/admin/salt/testing.nix             |    2 +-
 pkgs/tools/backup/borg/default.nix            |    2 +-
 pkgs/tools/networking/httpie/default.nix      |    2 +-
 .../networking/speedtest-cli/default.nix      |    2 +-
 pkgs/tools/package-management/nox/default.nix |    2 +-
 pkgs/tools/security/sshuttle/default.nix      |    2 +-
 pkgs/tools/text/grin/default.nix              |    2 +-
 pkgs/tools/video/vnc2flv/default.nix          |    2 +-
 pkgs/top-level/python-packages.nix            | 1978 ++++++++---------
 31 files changed, 1025 insertions(+), 1025 deletions(-)

[nixlore: this patch is 354533 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
diff --git a/pkgs/applications/misc/khal/default.nix b/pkgs/applications/misc/khal/default.nix
diff --git a/pkgs/applications/misc/pitz/default.nix b/pkgs/applications/misc/pitz/default.nix
diff --git a/pkgs/applications/science/spyder/default.nix b/pkgs/applications/science/spyder/default.nix
diff --git a/pkgs/applications/version-management/bugseverywhere/default.nix b/pkgs/applications/version-management/bugseverywhere/default.nix
diff --git a/pkgs/applications/window-managers/i3/pystatus.nix b/pkgs/applications/window-managers/i3/pystatus.nix
diff --git a/pkgs/development/arduino/ino/default.nix b/pkgs/development/arduino/ino/default.nix
diff --git a/pkgs/development/compilers/julia/git.nix b/pkgs/development/compilers/julia/git.nix
diff --git a/pkgs/development/python-modules/buildout-nix/default.nix b/pkgs/development/python-modules/buildout-nix/default.nix
diff --git a/pkgs/development/python-modules/h5py/default.nix b/pkgs/development/python-modules/h5py/default.nix
diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
diff --git a/pkgs/development/python-modules/pycrypto/default.nix b/pkgs/development/python-modules/pycrypto/default.nix
diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
diff --git a/pkgs/development/python-modules/tables/default.nix b/pkgs/development/python-modules/tables/default.nix
diff --git a/pkgs/development/python-modules/yolk/default.nix b/pkgs/development/python-modules/yolk/default.nix
diff --git a/pkgs/development/tools/build-managers/buildbot-slave/default.nix b/pkgs/development/tools/build-managers/buildbot-slave/default.nix
diff --git a/pkgs/development/tools/build-managers/buildbot/default.nix b/pkgs/development/tools/build-managers/buildbot/default.nix
diff --git a/pkgs/development/tools/devpi-client/default.nix b/pkgs/development/tools/devpi-client/default.nix
diff --git a/pkgs/servers/matrix-synapse/default.nix b/pkgs/servers/matrix-synapse/default.nix
diff --git a/pkgs/tools/admin/cli53/default.nix b/pkgs/tools/admin/cli53/default.nix
diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
diff --git a/pkgs/tools/admin/salt/testing.nix b/pkgs/tools/admin/salt/testing.nix
diff --git a/pkgs/tools/backup/borg/default.nix b/pkgs/tools/backup/borg/default.nix
diff --git a/pkgs/tools/networking/httpie/default.nix b/pkgs/tools/networking/httpie/default.nix
diff --git a/pkgs/tools/networking/speedtest-cli/default.nix b/pkgs/tools/networking/speedtest-cli/default.nix
diff --git a/pkgs/tools/package-management/nox/default.nix b/pkgs/tools/package-management/nox/default.nix
diff --git a/pkgs/tools/security/sshuttle/default.nix b/pkgs/tools/security/sshuttle/default.nix
diff --git a/pkgs/tools/text/grin/default.nix b/pkgs/tools/text/grin/default.nix
diff --git a/pkgs/tools/video/vnc2flv/default.nix b/pkgs/tools/video/vnc2flv/default.nix
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0da98fd2729e2ceeef2cb2e3b87bbcd9d2555838.patch
