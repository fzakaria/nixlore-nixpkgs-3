From: "Ding Xiang Fei" <dingxiangfei2009@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/33] stop concourse-pipeline-resource from syncing fly with concourse
Date: Wed, 09 Jan 2019 07:45:31 +0000
Message-ID: <53691.patch.2a19d2a8d339@nixpkgs.nixlore.dev>
In-Reply-To: <53691@nixpkgs.nixlore.dev>
References: <53691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53691/commits/2a19d2a8d3391b7dc6b5b9efa6cbb7bccc570b40
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../concourse-pipeline-resource/fly.patch      | 18 ++++++++++++++++++
 1 file changed, 18 insertions(+)
 create mode 100644 pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/fly.patch

diff --git a/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/fly.patch b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/fly.patch
new file mode 100644
index 000000000000..c0783ad90f01
--- /dev/null
+++ b/pkgs/development/tools/continuous-integration/concourse/assets/resources/concourse-pipeline-resource/fly.patch
@@ -0,0 +1,18 @@
+diff --git a/fly/fly.go b/fly/fly.go
+index 661696e..a50d74a 100644
+--- a/fly/fly.go
++++ b/fly/fly.go
+@@ -69,12 +69,7 @@ func (f command) Login(
+ 		return nil, err
+ 	}
+ 
+-	syncOut, err := f.run("sync")
+-	if err != nil {
+-		return nil, err
+-	}
+-
+-	return append(loginOut, syncOut...), nil
++	return loginOut, nil
+ }
+ 
+ func (f command) Pipelines() ([]string, error) {
