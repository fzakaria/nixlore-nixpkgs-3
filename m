From: "theta" <tom-vautray@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mull: init at 0.39.2
Date: Mon, 21 Dec 2026 09:29:44 +0000
Message-ID: <605402.patch.e4acd67f6cfe@nixpkgs.nixlore.dev>
In-Reply-To: <605402@nixpkgs.nixlore.dev>
References: <605402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605402/commits/e4acd67f6cfeff9ba120c3ca08aded0974b5a127
X-GitHub-Login: M4jor-Tom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (OpenAI GPT-6.3 Astra)
---
 pkgs/by-name/mu/mull/package.nix  |  96 ++++++++++++++++++++++++++++
 pkgs/by-name/mu/mull/sources.json | 101 ++++++++++++++++++++++++++++++
 2 files changed, 197 insertions(+)
 create mode 100644 pkgs/by-name/mu/mull/package.nix
 create mode 100644 pkgs/by-name/mu/mull/sources.json

diff --git a/pkgs/by-name/mu/mull/package.nix b/pkgs/by-name/mu/mull/package.nix
new file mode 100644
index 000000000000..f9210c98d4b3
--- /dev/null
+++ b/pkgs/by-name/mu/mull/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  libgcc,
+  llvmPackages,
+  runCommand,
+  versionCheckHook,
+}:
+
+let
+  sources = lib.importJSON ./sources.json;
+  platform = sources.platforms.${stdenvNoCC.hostPlatform.system};
+  llvmVersion = llvmPackages.llvm.version;
+  major = lib.versions.major llvmVersion;
+  debs = platform.llvm.${llvmVersion} or (throw "mull: no upstream build for LLVM ${llvmVersion}");
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mull";
+  inherit (sources) version;
+
+  srcs = map fetchurl [
+    platform.base
+    debs.frontend
+    debs.extras
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+  ];
+  buildInputs = [
+    libgcc
+    llvmPackages.llvm.lib
+    llvmPackages.libclang.lib
+  ];
+
+  dontUnpack = true;
+  installPhase = ''
+    runHook preInstall
+    for deb in "''${srcs[@]}"; do
+      dpkg-deb -x "$deb" .
+    done
+    mv usr "$out"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  passthru = {
+    inherit llvmPackages;
+    plugin = "lib/mull-ir-frontend-${major}";
+    tests.mutation =
+      runCommand "mull-mutation-test"
+        {
+          nativeBuildInputs = [
+            finalAttrs.finalPackage
+            llvmPackages.clang
+          ];
+        }
+        ''
+          cat > main.c <<'EOF'
+          int add(int a, int b) { return a + b; }
+          int main(void) { return add(2, 3) == 5 ? 0 : 1; }
+          EOF
+          clang -fpass-plugin=${finalAttrs.finalPackage}/${finalAttrs.passthru.plugin} \
+            -g -grecord-command-line main.c -o main
+          mull-runner ./main | grep -F 'Mutation score: 100%' > "$out"
+
+          clang -O0 -g -grecord-command-line -emit-llvm -c main.c -o main.bc
+          mull-instrument-${major} main.bc -o mutated.bc
+          clang mutated.bc -o mutated
+          mull-runner --reporters SQLite --report-name report ./mutated
+          mull-reporter --reporters IDE report.sqlite | grep -F 'Mutation score: 100%'
+          echo '-std=c11' > compile_flags.txt
+          mull-rewriter-${major} --report report.sqlite --root "$PWD" --output-dir rewritten -p "$PWD" main.c
+          clang rewritten/main.c -o rewritten-main
+          ./rewritten-main
+        '';
+  };
+
+  meta = {
+    description = "Practical mutation testing for C and C++ (LLVM ${major})";
+    homepage = "https://github.com/mull-project/mull";
+    license = lib.licenses.asl20;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    mainProgram = "mull-runner";
+    maintainers = with lib.maintainers; [ M4jor-Tom ];
+    platforms = builtins.attrNames sources.platforms;
+  };
+})
diff --git a/pkgs/by-name/mu/mull/sources.json b/pkgs/by-name/mu/mull/sources.json
new file mode 100644
index 000000000000..e901af3da28c
--- /dev/null
+++ b/pkgs/by-name/mu/mull/sources.json
@@ -0,0 +1,101 @@
+{
+  "version": "0.39.2",
+  "platforms": {
+    "x86_64-linux": {
+      "base": {
+        "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-0.39.2-ubuntu-amd64-26.04.deb",
+        "hash": "sha256-KxUNnMpeyQlMjSPNhVg9VT0Ju3Z6LrIfaNBzGVQBrSs="
+      },
+      "llvm": {
+        "19.1.7": {
+          "frontend": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-19-0.39.2-LLVM-19.1.7-ubuntu-amd64-26.04.deb",
+            "hash": "sha256-0pl8MJayxkQTsFBEHjQwnBdr0jnqin5EHke2iwhIOCo="
+          },
+          "extras": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-Extras-19-0.39.2-LLVM-19.1.7-ubuntu-amd64-26.04.deb",
+            "hash": "sha256-CwivU0v/VSVxQqW53LZxXONc9askUuWvlxg3gZXIAmo="
+          }
+        },
+        "20.1.8": {
+          "frontend": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-20-0.39.2-LLVM-20.1.8-ubuntu-amd64-26.04.deb",
+            "hash": "sha256-QDFhM50W3QwxxqouPtGo9rmOoGYF1BTVjhsFovIBRxI="
+          },
+          "extras": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-Extras-20-0.39.2-LLVM-20.1.8-ubuntu-amd64-26.04.deb",
+            "hash": "sha256-xC4xBF7J5M5wxW8ibt8rss4hWzSp/NCR1olIGiwCvVI="
+          }
+        },
+        "21.1.8": {
+          "frontend": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-21-0.39.2-LLVM-21.1.8-ubuntu-amd64-26.04.deb",
+            "hash": "sha256-ENvp3YF4bE+tIAPzwixKpM0XntokRpgxfLZv4zKPJBo="
+          },
+          "extras": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-Extras-21-0.39.2-LLVM-21.1.8-ubuntu-amd64-26.04.deb",
+            "hash": "sha256-3KMD2bNBL1NcBTT7vMOo3b55oHKZ1p2JG4lRtcts4Pw="
+          }
+        },
+        "22.1.8": {
+          "frontend": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-22-0.39.2-LLVM-22.1.8-debian-amd64-13.deb",
+            "hash": "sha256-IHOkVmro/Db4BcuNqrdcksQEXPWimrhpJNw0UyP+T/c="
+          },
+          "extras": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-Extras-22-0.39.2-LLVM-22.1.8-debian-amd64-13.deb",
+            "hash": "sha256-bv9UrLjeSP17b03kaSLFQDuZoDhcjbu8PblHPn+j54Q="
+          }
+        }
+      }
+    },
+    "aarch64-linux": {
+      "base": {
+        "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-0.39.2-ubuntu-aarch64-26.04.deb",
+        "hash": "sha256-Qd0x9fAHDZ5qz/EXQIZfDI790Bn1XRumQhxI72VXuBM="
+      },
+      "llvm": {
+        "19.1.7": {
+          "frontend": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-19-0.39.2-LLVM-19.1.7-ubuntu-aarch64-26.04.deb",
+            "hash": "sha256-ySWU2FwP7Xa82bVax1qO5KtdoDhimorldTSTCF+vY5w="
+          },
+          "extras": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-Extras-19-0.39.2-LLVM-19.1.7-ubuntu-aarch64-26.04.deb",
+            "hash": "sha256-wFnaJUQpMgPcScLUC8l+8pOqcH+zIrn3m4T7ifpdENc="
+          }
+        },
+        "20.1.8": {
+          "frontend": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-20-0.39.2-LLVM-20.1.8-ubuntu-aarch64-26.04.deb",
+            "hash": "sha256-Ebo33ouQg07o5Cb92zDOU4VbPC/HfzQzBcubLp7p5FE="
+          },
+          "extras": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-Extras-20-0.39.2-LLVM-20.1.8-ubuntu-aarch64-26.04.deb",
+            "hash": "sha256-yXtZS13K1YldFlohto6A58SdSB6vlOKmjzmIe0Sc07s="
+          }
+        },
+        "21.1.8": {
+          "frontend": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-21-0.39.2-LLVM-21.1.8-ubuntu-aarch64-26.04.deb",
+            "hash": "sha256-eBto3dGYIuz3N+sG8lQdts06QC7oiS16qJD2ff0hmi0="
+          },
+          "extras": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-Extras-21-0.39.2-LLVM-21.1.8-ubuntu-aarch64-26.04.deb",
+            "hash": "sha256-GTAD5oXJDFZFgdiZULZyc85vqu/clYVd7Q6JVDojoRc="
+          }
+        },
+        "22.1.8": {
+          "frontend": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-22-0.39.2-LLVM-22.1.8-debian-aarch64-13.deb",
+            "hash": "sha256-B4CFUASKu9Qmxhh8vczpAMY2EG6dRJ8PZX13Evp9hMM="
+          },
+          "extras": {
+            "url": "https://github.com/mull-project/mull/releases/download/0.39.2/Mull-Extras-22-0.39.2-LLVM-22.1.8-debian-aarch64-13.deb",
+            "hash": "sha256-rJU4sWLOYlHCEodEfgQ2fRocT4lYa7fy1vIdm8TRCL4="
+          }
+        }
+      }
+    }
+  }
+}
