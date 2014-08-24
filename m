From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Android update
Date: Sun, 24 Aug 2014 13:36:13 +0000
Message-ID: <3752.c53193202@nixpkgs.nixlore.dev>
In-Reply-To: <3752@nixpkgs.nixlore.dev>
References: <3752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3752#issuecomment-53193202
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just checked the changes and it needs some work.

First: the androidsdk_4_4 attribute is doubly defined in the following file: pkgs/development/mobile/androidenv/default.nix causing an evaluation error.

Second, some tools that I used to patch have been removed. As a consequence, androidenv.buildApp { } no longer works.

I have developed a simple test case that you can use to validate it: https://github.com/svanderburg/nix-androidenvtests

Currently it outputs the following:

-do-debug:
 [zipalign] Running zip align on final apk...

BUILD FAILED
/nix/store/avcmckslv12iad3ajphjwac067ljkvl1-android-sdk-23.0.2/libexec/android-sdk-linux/tools/ant/build.xml:1037: The following error occurred while executing this line:
/nix/store/avcmckslv12iad3ajphjwac067ljkvl1-android-sdk-23.0.2/libexec/android-sdk-linux/tools/ant/build.xml:1039: The following error occurred while executing this line:
/nix/store/avcmckslv12iad3ajphjwac067ljkvl1-android-sdk-23.0.2/libexec/android-sdk-linux/tools/ant/build.xml:335: Execute failed: java.io.IOException: Cannot run program "/nix/store/avcmckslv12iad3ajphjwac067ljkvl1-android-sdk-23.0.2/libexec/android-sdk-linux/build-tools/android-4.4W/zipalign": error=2, No such file or directory

The problem is that zipalign can either not be found or is not properly patched with patchelf.

These issues need to be resolved before I can accept the pull request.
