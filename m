From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Update .travis.yml
Date: Mon, 18 Jul 2016 19:50:48 +0000
Message-ID: <17074.patch.648d6b30ed29@nixpkgs.nixlore.dev>
In-Reply-To: <17074@nixpkgs.nixlore.dev>
References: <17074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17074/commits/648d6b30ed29c373e57ed2af1eb32c553d05fb65
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index 14e1d4d497b0..3973bf53d4fc 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -14,7 +14,7 @@ matrix:
               - sudo apt-get -qqy purge build-essential chromium-browser 'llvm.*' 'postgresql.*' 'python.*' perl google-chrome-stable imagemagick ruby rsync subversion google-cloud-sdk 'emacs.*' w3m libxtst6 'erlang.*' qdbus 'qt.*' rabbitmq-server redis-server shared-mime-info sound-theme-freedesktop sphinxsearch 'sqlite3.*' tmux 'vim.*' 'x11.*' 'xfonts.*' xkb-data xml-core 'xorg.*' 'xserver.*' 'openjdk-.*' 'icedtea-.*' 'icedtea6-.*' 'libgnome.*'
               - sudo apt-get -qqy autoremove
               - sudo apt-get -qqy clean
-              - sudo rm -rf /usr/ /var/
+              - sudo rm -rf /usr/ /var/ /opt/
               - df -h
           script: ./maintainers/scripts/travis-nox-review-pr.sh pr
         - os: osx
