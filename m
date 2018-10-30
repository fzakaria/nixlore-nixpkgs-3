From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update android sdk, add license config option and selectable build tools
Date: Tue, 30 Oct 2018 20:09:20 +0000
Message-ID: <48848.c434450979@nixpkgs.nixlore.dev>
In-Reply-To: <48848@nixpkgs.nixlore.dev>
References: <48848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48848#issuecomment-434450979
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 I made these changes to create expo/expo#2506; you could use that PR's branch as a test.

After checking it out, you can look at `android/shell.nix`, which uses the updated sdk, the modified ndk, and the new build-tools versions argument.  The command `nix-shell --run make-release.sh` should run a successful gradle build (and then error because you don't have our app signing keys).

I've also been able to get owncloud/android building with this shell.nix:
```
let
  nixsrc = builtins.fetchTarball {
    url = "https://github.com/nicknovitski/nixpkgs/archive/android-sdk-26-licenses.tar.gz";
    sha256 = "1c52sksgla3fprb2xrw47992jx3lphcr5wqs51xnl607dimflxgm";
  };

  nixpkgs = import nixsrc {
    config = {
      allowUnfree = true;
      android_sdk.accept_license = true;
    };
  };

  sdk = nixpkgs.androidenv.androidsdk {
     platformVersions = [ "26" ];
     buildToolsVersions = [ "27.0.3" ];
     abiVersions = [ "x86" "x86_64"];
     useGoogleAPIs = true;
   };
   sdk_root = "${sdk}/libexec";

in

nixpkgs.mkShell {

  LANG="en_US.UTF-8";
  JAVA_HOME=nixpkgs.openjdk8;
  ANDROID_SDK_ROOT=sdk_root;

  nativeBuildInputs = with nixpkgs;[
    nodejs-8_x
    openjdk8
    sdk
  ];
}
```
...and the command `nix-shell --pure --run "./gradlew assembleDebug && ./gradlew :testDebug"`
