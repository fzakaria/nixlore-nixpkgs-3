From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: android-studio/android-sdk: cannot install/upgrade Android SDK packages
Date: Sun, 05 Jul 2015 12:07:41 +0000
Message-ID: <8650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8650
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At the moment the different Android SDKs are packaged in NixOS. However, Google made its own package manager for these packages: Android SDK Manager. The Android SDK Manager cannot install or upgrade packages, because ANDROID_HOME is set to a /nix/store path, which is read-only.

In addition, Android Studio has a dependency on one Android SDK. At the moment it is `androidsdk_4_4` (https://github.com/NixOS/nixpkgs/blob/af3d395cfe4666973e4cf4105a1b05b509ff1bab/pkgs/top-level/all-packages.nix#L11456). If one wants to develop (using Android Studio) for a different SDK, then you'd need to alter nixpkgs or nixpkgs/config.nix to do so.

I don't know whether I'm missing something, but for actual day-to-day usage it is probably more practical to let Androids SDK Manager do its thing in a home directory and not set `ANDROID_HOME` to a `/nix/store` path.

What is the best way to solve this problem? Those who use Android Studio on NixOS, how do you make this practical?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8650
