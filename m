From: "Benjamin Lovering" <benjaminlovering1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] pureref: fix fetching pinned version
Date: Fri, 01 Jan 2027 09:53:31 +0000
Message-ID: <610097.patch.41455254c14d@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/41455254c14d7baa4d37ac67f7ebcd48dd297a14
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a new version of pureref is released the download url ignores version and redirects to the latest version. Instead of following the redirect the version and download key is directly added to the cdn URL.

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit 2e72af79203bb1de36221fae2f12df81a8c37fe0)
---
 pkgs/by-name/pu/pureref/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pu/pureref/package.nix b/pkgs/by-name/pu/pureref/package.nix
index 2546855ac010..464b62eb3a36 100644
--- a/pkgs/by-name/pu/pureref/package.nix
+++ b/pkgs/by-name/pu/pureref/package.nix
@@ -32,7 +32,9 @@ let
       }
       ''
         key="$(${downloadKeyCmd})"
-        curl -L "${archiveUrl version "$key"}" --output $out
+        redirect="$(${kindCurl} -o /dev/null -w '%{redirect_url}' "${archiveUrl version "$key"}")"
+        cdnKey="$(echo "$redirect" | sed 's/.*key=//')"
+        ${kindCurl} --fail -L "https://cdn.pureref.dev/build.php?build=LINUX64.Appimage&version=${version}&key=$cdnKey" --output $out
       '';
 
   archive = appimageTools.extract { inherit pname version src; };
