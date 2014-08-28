From: "Russell O'Connor" <oconnorr@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Replace depricated gcutil with gcloude compute in gce/create-gce.sh
Date: Thu, 28 Aug 2014 21:55:30 +0000
Message-ID: <3838.patch.a7ef1a50cb0b@nixpkgs.nixlore.dev>
In-Reply-To: <3838@nixpkgs.nixlore.dev>
References: <3838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3838/commits/a7ef1a50cb0bd90050925fead6ac52abfeea277b
X-GitHub-Login: oconnorr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/gce/create-gce.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/maintainers/scripts/gce/create-gce.sh b/nixos/maintainers/scripts/gce/create-gce.sh
index 4261e8bf06b3..fc476fb6e403 100755
--- a/nixos/maintainers/scripts/gce/create-gce.sh
+++ b/nixos/maintainers/scripts/gce/create-gce.sh
@@ -12,4 +12,4 @@ img=$(echo gce/*.tar.gz)
 if ! gsutil ls gs://${BUCKET_NAME}/$(basename $img); then
   gsutil cp $img gs://${BUCKET_NAME}/$(basename $img)
 fi
-gcutil addimage $(basename $img .raw.tar.gz | sed 's|\.|-|' | sed 's|_|-|') gs://${BUCKET_NAME}/$(basename $img)
+gcloud compute images create $(basename $img .raw.tar.gz | sed 's|\.|-|' | sed 's|_|-|') --source-uri gs://${BUCKET_NAME}/$(basename $img)
