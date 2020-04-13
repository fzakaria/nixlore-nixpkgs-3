From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Mon, 13 Apr 2020 17:14:15 +0000
Message-ID: <76420.c612995139@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-612995139
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still having issues with the `{ android_sdk.accept_license: true }` option. I've tried putting it in `~/.config/nixpkgs/config.nix`, also like this:
```
with import ../nixpkgs {
  config = {
    android_sdk.accept_license = true;
  };
};

mkShell {
  buildInputs = [
    flutterPackages.beta
    androidsdk_9_0
  ];

  shellHook=''
      echo -e "\e[0;32mWelcome to Project Development\e[m"
      echo -e "Path to the Flutter SDK to enter in android-studio:"
      echo -e "\e[0;34m${flutterPackages.beta.unwrapped}\e[m"

      echo -e "It is advised to add \e[1;34mprograms.adb.enable = true;\e[m to your nix configuration"
      echo -e "Furthermore, add your user to the \e[1;34madbusers\e[m group."
  '';
  ANDROID_HOME = "${androidsdk_9_0}/libexec/android-sdk";
  #ANDROID_SDK_ROOT = "/home/janus/Android/Sdk";
  JAVA_HOME="${pkgs.jdk.home}";
  NIX_BUILD_SHELL = "${zsh}";

}
```
but `flutter-beta doctor` still prints it as unaccepted. Any ideas? I'd prefer it to be contained within `shell.nix`

Error below:
```
[!] Android toolchain - develop for Android devices (Android SDK version 28.0.3)
    ✗ Android license status unknown.
      Try re-installing or updating your Android SDK Manager.
      See https://developer.android.com/studio/#downloads or visit https://flutter.dev/setup/#android-setup for detailed instructions.
```
