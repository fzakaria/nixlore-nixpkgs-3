From: "JuanPablo Gomez Uribe" <dev.GomezUribe.JuanPablo@dev.bwater.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mesos: Fix insecure Maven domain
Date: Tue, 28 Jan 2020 10:39:27 +0000
Message-ID: <78703.patch.ffc34491db3e@nixpkgs.nixlore.dev>
In-Reply-To: <78703@nixpkgs.nixlore.dev>
References: <78703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78703/commits/ffc34491db3e4f3126acf1dda6d3d311dd2f95a3
X-GitHub-Login: jpgu-epam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh b/pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh
index cf7318ecb273..1f31ee43cd95 100644
--- a/pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh
+++ b/pkgs/applications/networking/cluster/mesos/fetch-mesos-deps.sh
@@ -4,7 +4,7 @@ header "fetching Apache Mesos maven repo"
 function fetchArtifact {
   repoPath="$1"
   echo "Fetching $repoPath"
-  url="http://repo.maven.apache.org/maven2/$repoPath"
+  url="http://insecure.repo1.maven.org/maven2/$repoPath"
   mkdir -p $(dirname $out/$repoPath)
   curl --fail --location --insecure --retry 3 --max-redirs 20 "$url" --output "$out/$repoPath"
 }
