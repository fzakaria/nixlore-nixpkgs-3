From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] commonmark -> org
Date: Tue, 29 Oct 2019 12:01:16 +0000
Message-ID: <72244.patch.e51a720a620c@nixpkgs.nixlore.dev>
In-Reply-To: <72244@nixpkgs.nixlore.dev>
References: <72244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72244/commits/e51a720a620c549c8bce8ddea7057425749cb3e3
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/dd-agent/README.md  | 17 -----------------
 pkgs/tools/networking/dd-agent/README.org | 18 ++++++++++++++++++
 2 files changed, 18 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/tools/networking/dd-agent/README.md
 create mode 100644 pkgs/tools/networking/dd-agent/README.org

diff --git a/pkgs/tools/networking/dd-agent/README.md b/pkgs/tools/networking/dd-agent/README.md
deleted file mode 100644
index 8cff23b9574c..000000000000
--- a/pkgs/tools/networking/dd-agent/README.md
+++ /dev/null
@@ -1,17 +0,0 @@
-To update datadog-agent v6 (v5 is deprecated and should be removed):
-
-1. Bump `version`, `rev`, `sha256` and `payloadVersion` in `datadog-agent.nix`
-2. `git clone https://github.com/DataDog/datadog-agent.git && cd datadog-agent`
-3. `git checkout <tag>`
-4. `nix-env -i -f https://github.com/nixcloud/dep2nix/archive/master.tar.gz`
-5. `dep2nix`
-6. `cp deps.nix $NIXPKGS/pkgs/tools/networking/dd-agent/datadog-agent-deps.nix`
-
-To update datadog-process-agent:
-
-1. Bump `version`, `rev` and `sha256` in `datadog-process-agent.nix`
-2. `git clone https://github.com/DataDog/datadog-process-agent.git && cd datadog-process-agent`
-3. `git checkout <tag>`
-4. `nix-env -i -f https://github.com/nixcloud/dep2nix/archive/master.tar.gz`
-5. `dep2nix`
-6. `cp deps.nix $NIXPKGS/pkgs/tools/networking/dd-agent/datadog-process-agent-deps.nix`
diff --git a/pkgs/tools/networking/dd-agent/README.org b/pkgs/tools/networking/dd-agent/README.org
new file mode 100644
index 000000000000..c5ce928ec276
--- /dev/null
+++ b/pkgs/tools/networking/dd-agent/README.org
@@ -0,0 +1,18 @@
+To update datadog-agent v6 (v5 is deprecated and should be removed):
+
+1. Bump =version=, =rev=, =sha256= and =payloadVersion= in
+   =datadog-agent.nix=
+2. =git clone https://github.com/DataDog/datadog-agent.git && cd datadog-agent=
+3. =git checkout <tag>=
+4. =nix-env -i -f https://github.com/nixcloud/dep2nix/archive/master.tar.gz=
+5. =dep2nix=
+6. =cp deps.nix $NIXPKGS/pkgs/tools/networking/dd-agent/datadog-agent-deps.nix=
+
+To update datadog-process-agent:
+
+1. Bump =version=, =rev= and =sha256= in =datadog-process-agent.nix=
+2. =git clone https://github.com/DataDog/datadog-process-agent.git && cd datadog-process-agent=
+3. =git checkout <tag>=
+4. =nix-env -i -f https://github.com/nixcloud/dep2nix/archive/master.tar.gz=
+5. =dep2nix=
+6. =cp deps.nix $NIXPKGS/pkgs/tools/networking/dd-agent/datadog-process-agent-deps.nix=
