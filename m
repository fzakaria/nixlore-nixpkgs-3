From: "Fahad Sadah" <92872+fahadsadah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] build-support: tidy fetchSvn
Date: Mon, 18 Dec 2017 16:02:51 +0000
Message-ID: <32814.patch.60e937b8b2ee@nixpkgs.nixlore.dev>
In-Reply-To: <32814@nixpkgs.nixlore.dev>
References: <32814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32814/commits/60e937b8b2eebbed521aef369fe505192bc5c7e3
X-GitHub-Login: fahadsadah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove old workaround rendered unnecessary by af9db522cf7053797f5d0729698cfafe47aac9be
---
 pkgs/build-support/fetchsvn/builder.sh | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/build-support/fetchsvn/builder.sh b/pkgs/build-support/fetchsvn/builder.sh
index 8ed30b37fc7f..c386a3f3489f 100644
--- a/pkgs/build-support/fetchsvn/builder.sh
+++ b/pkgs/build-support/fetchsvn/builder.sh
@@ -22,11 +22,7 @@ if test -z "$LC_ALL"; then
     export LC_ALL="en_US.UTF-8"
 fi;
 
-# Pipe the "p" character into Subversion to force it to accept the
-# server's certificate.  This is perfectly safe: we don't care
-# whether the server is being spoofed --- only the cryptographic
-# hash of the output matters. Pass in extra p's to handle redirects.
-printf 'p\np\np\n' | svn export --trust-server-cert --non-interactive \
+svn export --trust-server-cert --non-interactive \
     ${ignoreExternals:+--ignore-externals} ${ignoreKeywords:+--ignore-keywords} \
     -r "$rev" "$url" "$out"
 
