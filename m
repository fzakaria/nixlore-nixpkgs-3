From: "Kevin Quick" <quick@sparq.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchgitrevision: fix parsing of response
Date: Thu, 19 Oct 2017 07:14:23 +0000
Message-ID: <30569.patch.2cda809b8bb8@nixpkgs.nixlore.dev>
In-Reply-To: <30569@nixpkgs.nixlore.dev>
References: <30569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30569/commits/2cda809b8bb8a01e2d7bb76e113117b66fee7e2b
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The git ls-remote command will return results like:

somelonghash    refs/heads/branch1
another_hash    refs/heads/master
another1hash    refs/tags/4.1.3
another2hash    refs/tags/4.1.0

The parsing of the response now accomodates any interim reference
identifier, enabling fetchgitrevision to work for both branches and
tags, whereas previously it would never match anything for modern
github responses (although the old matching behavior is preserved in
case older github was less specific in the ls-remote response).
---
 pkgs/build-support/fetchgitrevision/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/fetchgitrevision/default.nix b/pkgs/build-support/fetchgitrevision/default.nix
index d0bc3fadcf07..a8dba01d030e 100644
--- a/pkgs/build-support/fetchgitrevision/default.nix
+++ b/pkgs/build-support/fetchgitrevision/default.nix
@@ -6,7 +6,7 @@ runCommand: git: cacert: repository: branch:
     ''
       rev=$(git -c http.sslCAinfo=${cacert}/etc/ssl/certs/ca-bundle.crt \
                 ls-remote ${repository} | \
-            grep "refs/${branch}$" | awk '{ print $1 }')
+            egrep "refs(/.*|)/${branch}$" | awk '{ print $1 }')
       echo "[ \"$rev\" ]" > $out
       echo Latest revision in ${branch} is $rev
     '')
