From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] profanity: recreate darwin patch
Date: Sat, 20 Apr 2019 19:54:57 +0000
Message-ID: <59931.patch.eca792adb1fc@nixpkgs.nixlore.dev>
In-Reply-To: <59931@nixpkgs.nixlore.dev>
References: <59931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59931/commits/eca792adb1fc99aea0433978da21baf4e70b867f
X-GitHub-Login: eri451
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for v0.6.0 sources
---
 .../profanity/patches/packages-osx.patch            | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch

diff --git a/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch b/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch
new file mode 100644
index 000000000000..796ec6b0a615
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/profanity/patches/packages-osx.patch
@@ -0,0 +1,13 @@
+diff --git a/configure.ac b/configure.ac
+index 5c00aca..eb78060 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -23,7 +23,6 @@ PLATFORM="unknown"
+ AS_CASE([$host_os],
+     [freebsd*], [PLATFORM="freebsd"],
+     [openbsd*], [PLATFORM="openbsd"],
+-    [darwin*], [PLATFORM="osx"],
+     [cygwin], [PLATFORM="cygwin"],
+     [PLATFORM="nix"])
+ 
+
