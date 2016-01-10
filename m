From: "Eelco Dolstra" <eelco.dolstra@logicblox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/56] set-source-date-epoch-to-latest.sh: Support Darwin
Date: Sun, 10 Jan 2016 10:43:48 +0000
Message-ID: <12295.patch.38460cfe7246@nixpkgs.nixlore.dev>
In-Reply-To: <12295@nixpkgs.nixlore.dev>
References: <12295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12295/commits/38460cfe7246f34ccb09768b1435b9dcfd739e3b
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/set-source-date-epoch-to-latest.sh          | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
index e57848cff558..9e325106f821 100644
--- a/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
+++ b/pkgs/build-support/setup-hooks/set-source-date-epoch-to-latest.sh
@@ -1,12 +1,6 @@
 updateSourceDateEpoch() {
     local path="$1"
 
-    # FIXME: Support Darwin.
-    if ! [[ $system =~ linux ]]; then
-        exit 1
-        return
-    fi
-
     # Get the last modification time of all regular files, sort them,
     # and get the most recent. Maybe we should use
     # https://github.com/0-wiz-0/findnewest here.
