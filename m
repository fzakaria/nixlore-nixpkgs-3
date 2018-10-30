From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Update android sdk, add license config option and selectable build tools
Date: Tue, 30 Oct 2018 21:04:01 +0000
Message-ID: <48848.c434468876@nixpkgs.nixlore.dev>
In-Reply-To: <48848@nixpkgs.nixlore.dev>
References: <48848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48848#issuecomment-434468876
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to set ANDROID_HOME instead of ANDROID_SDK_ROOT, but it worked out in the end:
```nix
 with import <nixpkgs> {
    config = {
      allowUnfree = true;
      android_sdk.accept_license = true;
    };
  };

  let
    sdk = androidenv.androidsdk {
       platformVersions = [ "26" ];
       buildToolsVersions = [ "27.0.3" ];
       abiVersions = [ "x86" "x86_64"];
       useGoogleAPIs = true;
     };
  in mkShell {
    LANG="en_US.UTF-8";
    ANDROID_HOME="${sdk}/libexec";

    nativeBuildInputs = [
      glibcLocales
      nodejs-8_x
      openjdk8
      sdk
    ];
  }
```
I wonder if we should add this an example like this into nixpkgs or in the wiki?
