From: "lucafavatella" <lucafavatella@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] androidenv: update generated expressions
Date: Mon, 09 Mar 2020 19:10:23 +0000
Message-ID: <82118.c596728121@nixpkgs.nixlore.dev>
In-Reply-To: <82118@nixpkgs.nixlore.dev>
References: <82118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82118#issuecomment-596728121
X-GitHub-Login: lucafavatella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested execution of all binary files (usually in `./result/bin/`)
> * I tested some binaries, not all. Please refer to comments for details.

Here is the comment (so the comment stays in the record with the commit history in the GitHub PR events sequence as shown in Web UI): I tested binaries `adb` and `run-test-emulator` on Ubuntu Bionic. The relevant excerpts of my usage are the following.
```yaml
  - >
    nix-build
    -Q
    -E '
      with import (builtins.fetchGit {
        url = "https://github.com/lucafavatella/nixpkgs.git";
        ref = "emulator-google_apis_playstore";
        rev = "8ccc3870b0dca42593067c5bd78761f5d6f9da6b";
      }) {
        config.android_sdk.accept_license = true;
      };
      androidenv.emulateApp {
        name = "emulator-Device";
        /*
         * Android API 28 is Android 9.0.
         * See https://developer.android.com/studio/releases/platforms#9.0
         */
        platformVersion = "28";
        /*
         * From https://developer.android.com/studio/releases/emulator#support_for_arm_binaries_on_android_9_and_11_system_images :
         *
         * > ... you can now use the Android 9 x86 system image or any
         * > Android 11 system image to run your app – it is no longer
         * > necessary to download a specific system image to run ARM
         * > binaries.  These Android 9 and Android 11 system images support
         * > ARM by default and provide dramatically improved performance
         * > when compared to those with full ARM emulation.
         * >
         * > Known issues
         * > Some ARMv7 binaries fail to run on Android 11 x86 and x86_64
         * > system images.  Consider building for ARM64 when targeting
         * > Android 11.
         */
        abiVersion = "x86";
        systemImageType = "google_apis_playstore";
      }
    '
    -o emulator
  - test -f emulator/bin/run-test-emulator  # Ref https://github.com/NixOS/nixpkgs/blob/8d178aeed27482df666208a96b04357afc9726ad/pkgs/development/mobile/androidenv/emulate-app.nix#L134
  #
  - >
    nix-build
    -Q
    -E '
      with import <nixpkgs> {
        config.android_sdk.accept_license = true;
      };
      let
        androidComposition = androidenv.composeAndroidPackages {
        };
      in
      androidComposition.platform-tools
    '
    -o platform-tools
  - test -f platform-tools/bin/adb  # Ref https://github.com/NixOS/nixpkgs/blob/8d178aeed27482df666208a96b04357afc9726ad/pkgs/development/mobile/androidenv/compose-android-packages.nix#L254
```
```yaml
  - export PATH="$(pwd)/platform-tools/bin:${PATH?}"
```
```yaml
  - |
    AUDIO="-no-audio"
    EMU_PARAMS="-verbose -no-snapshot -no-window -camera-back none -camera-front none -selinux permissive -qemu -m 2048 -skip-adb-auth"
    # This double "sudo" monstrosity is used to have Travis execute the
    # emulator with its new group permissions and help preserve the rule
    # of least privilege.
    sudo -E sudo -u $USER -E \
      env NIX_ANDROID_EMULATOR_FLAGS="${AUDIO?} ${EMU_PARAMS?}" \
      ./emulator/bin/run-test-emulator
```
```yaml
  - adb devices -l
```
Commit `8ccc3870b0dca42593067c5bd78761f5d6f9da6b` is the merge of this branch (as of f01278dea25) and of PR #82119 (as of 38aa25ae67e).
