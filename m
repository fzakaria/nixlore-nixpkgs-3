From: "Acyuta" <acyuta108@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Proposal to changes in contribution guidelines for custom nixpkgs contributors.
Date: Thu, 28 Feb 2019 21:49:10 +0000
Message-ID: <56545.patch.fe5090a56003@nixpkgs.nixlore.dev>
In-Reply-To: <56545@nixpkgs.nixlore.dev>
References: <56545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56545/commits/fe5090a56003579ae8c6672d36ca1b16ac971056
X-GitHub-Login: acyuta108
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .github/CONTRIBUTING.md | 23 +++++++++++++++++++++++
 README.md               |  1 +
 2 files changed, 24 insertions(+)

diff --git a/.github/CONTRIBUTING.md b/.github/CONTRIBUTING.md
index 07eddc80c253..8b30c807e29a 100644
--- a/.github/CONTRIBUTING.md
+++ b/.github/CONTRIBUTING.md
@@ -49,6 +49,29 @@ In addition to writing properly formatted commit messages, it's important to inc
 
 For package version upgrades and such a one-line commit message is usually sufficient.
 
+## Configuration instructions
+
+Installing and configuring packages from Nix (or in NixOS) is slightly different than other package managers or distros, where you often need to enable services, or specify settings for a package or service differently than the original package requires.
+
+It is even more relevant when your package builds/generates a configuration file expected by the binary or service. Think of udev rules, services (web servers, database engines) or networking (proxies, etc) configurations. Sometimes the user is expected to simply *enable* the package in their configuration.nix or config.nix for it to actually start working:
+
+```
+services.openssh.enable = true
+# or
+services.udev.extraRules = ''
+  SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="0925", ATTR{idProduct}=="3881", MODE="0666"
+''
+# or
+services.mosquitto = {
+    enable = true;
+    host = "0.0.0.0";
+    allowAnonymous = true;
+    users = {};
+  };
+```
+
+A README.md file along your *my_package*.nix will make your Nix friends very happy and productive, and will greatly reduce the uncertainty and/or confusion of installing and testing the software you have so kindly made available through Nix.
+
 ## Reviewing contributions
 
 See the nixpkgs manual for more details on how to [Review contributions](https://nixos.org/nixpkgs/manual/#sec-reviewing-contributions).
diff --git a/README.md b/README.md
index 29c023e4dcdf..11be94c10177 100644
--- a/README.md
+++ b/README.md
@@ -34,6 +34,7 @@ For pull requests, please rebase onto nixpkgs `master`.
 * [Continuous package builds for 18.09 release](https://hydra.nixos.org/jobset/nixos/release-18.09)
 * [Tests for unstable/master](https://hydra.nixos.org/job/nixos/trunk-combined/tested#tabs-constituents)
 * [Tests for 18.09 release](https://hydra.nixos.org/job/nixos/release-18.09/tested#tabs-constituents)
+* [Contributing](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md)
 
 Communication:
 
