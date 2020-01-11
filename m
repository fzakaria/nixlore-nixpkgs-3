From: "Jan Malakhovski" <oxij@oxij.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] firefoxPackages.tor-browser: unpack sources much more efficiently
Date: Sat, 11 Jan 2020 10:43:15 +0000
Message-ID: <77507.patch.e53c53b92238@nixpkgs.nixlore.dev>
In-Reply-To: <77507@nixpkgs.nixlore.dev>
References: <77507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77507/commits/e53c53b9223855059fc096418a7e63d41d1a76a3
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't need to spend time tracking hardlinks in `cp`,
`find ... -exec ...` is also very very very very sloooooooooooooooooooooooooooooow,
`find` followed by `xargs` with batching is equivalent, but much faster.
---
 pkgs/applications/networking/browsers/firefox/packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/browsers/firefox/packages.nix b/pkgs/applications/networking/browsers/firefox/packages.nix
index a01909516f5d..d4de4a30c61c 100644
--- a/pkgs/applications/networking/browsers/firefox/packages.nix
+++ b/pkgs/applications/networking/browsers/firefox/packages.nix
@@ -206,12 +206,12 @@ in {
     unpackPhase = ''
       # fetchFromGitHub produces ro sources, root dir gets a name that
       # is too long for shebangs. fixing
-      cp -a $src tor-browser
+      cp -R --no-dereference --preserve=mode $src tor-browser
       chmod -R +w tor-browser
       cd tor-browser
 
       # set times for xpi archives
-      find . -exec touch -d'2010-01-01 00:00' {} \;
+      find . -print0 | xargs -0 -n 1024 -- touch -d'2010-01-01 00:00'
     '';
 
     meta = (args.meta or {}) // {
