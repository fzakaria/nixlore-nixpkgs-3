From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] travis: remove stuff
Date: Mon, 18 Jul 2016 20:05:51 +0000
Message-ID: <17075.patch.5667383e4287@nixpkgs.nixlore.dev>
In-Reply-To: <17075@nixpkgs.nixlore.dev>
References: <17075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17075/commits/5667383e42877ee1106cd3c6a812b60a7f5dc989
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/.travis.yml b/.travis.yml
index 07e8006aa9ab..f1d0a96dd853 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -7,6 +7,11 @@ matrix:
               - ./maintainers/scripts/travis-nox-review-pr.sh nixpkgs-verify nixpkgs-manual nixpkgs-tarball
               - ./maintainers/scripts/travis-nox-review-pr.sh nixos-options nixos-manual
         - os: linux
+          before_script:
+              - sudo apt-get -qqy purge build-essential chromium-browser 'llvm.*' 'postgresql.*' 'python.*' perl google-chrome-stable imagemagick ruby rsync subversion google-cloud-sdk 'emacs.*' w3m libxtst6 'erlang.*' qdbus 'qt.*' rabbitmq-server redis-server shared-mime-info sound-theme-freedesktop sphinxsearch 'sqlite3.*' tmux 'vim.*' 'x11.*' 'xfonts.*' xkb-data xml-core 'xorg.*' 'xserver.*' 'openjdk-.*' 'icedtea-.*' 'icedtea6-.*' 'libgnome.*' fonts-dejavu-core fonts-ubuntu-font-family-console 'oracle-java.*' 'mysql.*' firefox-locale-pt mingw32 manpages
+              - sudo apt-get -qqy autoremove
+              - sudo apt-get -qqy clean
+              - sudo rm -rf /opt/
           sudo: required
           dist: trusty
           script: ./maintainers/scripts/travis-nox-review-pr.sh pr
