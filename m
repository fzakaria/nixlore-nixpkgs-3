From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] .github: Bump cachix/install-nix-action from 31.11.5 to 32.1.1
Date: Fri, 28 Aug 2026 20:55:30 +0000
Message-ID: <557507.patch.63f85421d731@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/63f85421d731a46ff3465e6f5e360df2d5b778bd
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205530.gyV8tXFb33WkEwXkMqKu0ES2ZIFEHP3hK-0o9JHLjhg@z>

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.11.5 to 32.1.1.
- [Release notes](https://github.com/cachix/install-nix-action/releases)
- [Changelog](https://github.com/cachix/install-nix-action/blob/master/RELEASE.md)
- [Commits](https://github.com/cachix/install-nix-action/compare/3dc140bfc76c49fbd4dd958429132e3746bcb086...f0447bf06aa65bf41cbcb8dc59be1676534b620c)

---
updated-dependencies:
- dependency-name: cachix/install-nix-action
  dependency-version: 32.1.1
  dependency-type: direct:production
  update-type: version-update:semver-major
...

Signed-off-by: dependabot[bot] <support@github.com>
---
 .github/workflows/build.yml | 2 +-
 .github/workflows/check.yml | 2 +-
 .github/workflows/eval.yml  | 8 ++++----
 .github/workflows/lint.yml  | 8 ++++----
 4 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
index 5245efd5406b..4e8aa01c28dd 100644
--- a/.github/workflows/build.yml
+++ b/.github/workflows/build.yml
@@ -55,7 +55,7 @@ jobs:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
           target-as-trusted-at: ${{ inputs.targetSha }}
 
-      - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+      - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
         with:
           # Sandbox is disabled on MacOS by default.
           extra_nix_config: sandbox = true
diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
index 8120f9d0c7da..bd65bab9749c 100644
--- a/.github/workflows/check.yml
+++ b/.github/workflows/check.yml
@@ -224,7 +224,7 @@ jobs:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
           target-as-trusted-at: ${{ inputs.targetSha }}
 
-      - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+      - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
diff --git a/.github/workflows/eval.yml b/.github/workflows/eval.yml
index dfdb41ffbca1..5804c9f7abd0 100644
--- a/.github/workflows/eval.yml
+++ b/.github/workflows/eval.yml
@@ -142,7 +142,7 @@ jobs:
             core.info(`Found pinned.json commit: ${ciPinBumpCommit}`)
 
       - name: Install Nix
-        uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+        uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       - name: Load supported versions
         id: versions
@@ -186,7 +186,7 @@ jobs:
           target-as-trusted-at: ${{ inputs.targetSha }}
 
       - name: Install Nix
-        uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+        uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
@@ -272,7 +272,7 @@ jobs:
           merge-multiple: true
 
       - name: Install Nix
-        uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+        uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       - name: Combine all output paths and eval stats
         run: |
@@ -478,7 +478,7 @@ jobs:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
 
       - name: Install Nix
-        uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+        uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       - name: Ensure flake outputs on all systems still evaluate
         run: nix flake check --all-systems --no-build './nixpkgs/untrusted?shallow=1'
diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
index 6b9f0667397b..a03af938b9d1 100644
--- a/.github/workflows/lint.yml
+++ b/.github/workflows/lint.yml
@@ -31,7 +31,7 @@ jobs:
         with:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
 
-      - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+      - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       # TODO: Figure out how to best enable caching for the treefmt job. Cachix won't work well,
       # because the cache would be invalidated on every commit - treefmt checks every file.
@@ -62,7 +62,7 @@ jobs:
         with:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
 
-      - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+      - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
@@ -88,7 +88,7 @@ jobs:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
           target-as-trusted-at: ${{ inputs.targetSha }}
 
-      - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+      - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
@@ -118,7 +118,7 @@ jobs:
           merged-as-untrusted-at: ${{ inputs.mergedSha }}
           target-as-trusted-at: ${{ inputs.targetSha }}
 
-      - uses: cachix/install-nix-action@3dc140bfc76c49fbd4dd958429132e3746bcb086 # v31.11.5
+      - uses: cachix/install-nix-action@f0447bf06aa65bf41cbcb8dc59be1676534b620c # v32.1.1
 
       - uses: cachix/cachix-action@ae1cbf444b9889291590b7d87f4b676406df16aa # v17
         continue-on-error: true
