From: "OhadRau" <OhadRau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 31 Mar 2018 21:36:59 +0000
Message-ID: <36759.c377725216@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-377725216
X-GitHub-Login: OhadRau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I'm going through the installation process by hand now in order to figure out the necessary steps:

1. Fix shebangs in scripts (opened an issue for this https://github.com/flutter/flutter/issues/16130)
2. `flutter/bin/flutter doctor` => Will fail after downloading the cached version of dart
3. Patch the cached dart ELF
4. `flutter/bin/flutter doctor` again
5. Will update as I continue

Prerequisites: Needs JDK and Android SDK (androidsdk + androidsdk_extras) pre-installed, won't work with Android Studio installed for some reason (I don't really feel like looking into this because it took me like an hour to get it to work without Android Studio--[this file](https://github.com/flutter/flutter/blob/8d11f5c763808fe440ac13610f16be3e357661af/packages/flutter_tools/lib/src/android/android_studio.dart) tries to get the Java version that Android Studio uses but on the NixOS package that doesn't exist).
