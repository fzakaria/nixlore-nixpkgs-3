From: "Matthew Justin Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] Update .travis.yml
Date: Mon, 18 Jul 2016 19:50:50 +0000
Message-ID: <17074.patch.e08e020b7cc5@nixpkgs.nixlore.dev>
In-Reply-To: <17074@nixpkgs.nixlore.dev>
References: <17074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17074/commits/e08e020b7cc54bd5fc5b69f2f3969d5fda75dbc6
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/.travis.yml b/.travis.yml
index 2bfe172132c2..195f5f0b9e66 100644
--- a/.travis.yml
+++ b/.travis.yml
@@ -14,7 +14,8 @@ matrix:
               - sudo apt-get -qqy purge build-essential chromium-browser 'llvm.*' 'postgresql.*' 'python.*' perl google-chrome-stable imagemagick ruby rsync subversion google-cloud-sdk 'emacs.*' w3m libxtst6 'erlang.*' qdbus 'qt.*' rabbitmq-server redis-server shared-mime-info sound-theme-freedesktop sphinxsearch 'sqlite3.*' tmux 'vim.*' 'x11.*' 'xfonts.*' xkb-data xml-core 'xorg.*' 'xserver.*' 'openjdk-.*' 'icedtea-.*' 'icedtea6-.*' 'libgnome.*'
               - sudo apt-get -qqy autoremove
               - sudo apt-get -qqy clean
-              - sudo rm -rf /usr/ /opt/
+              - sudo rm -rf /opt/
+              - dpkg --get-selections
               - df -h
           script: ./maintainers/scripts/travis-nox-review-pr.sh pr
         - os: osx
