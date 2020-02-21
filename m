From: "tgunnoe" <tgunnoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flutter: init 1.12.13+hotfix.8
Date: Fri, 21 Feb 2020 14:56:33 +0000
Message-ID: <76420.c589688126@nixpkgs.nixlore.dev>
In-Reply-To: <76420@nixpkgs.nixlore.dev>
References: <76420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76420#issuecomment-589688126
X-GitHub-Login: tgunnoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when I use  `ANDROID_HOME = "${pkgs.androidsdk_9_0}/libexec/android-sdk";` and I try to run the emulator, I also need to define `ANDROID_SDK_ROOT` as above. However when I try to run the emulator in android studio, the emulator remains blank and never works, no feedback provided. Running `flutter emulator --launch emu` outside of the editor gives a crash report about not being able to find X11 dependencies.

However, when I remove both `ANDROID_HOME` and `ANDROID_SDK_ROOT`from the example nix shell above, the emulator runs fine from within android-studio, but still generates X11 dependency errors outside of it. Any idea what's wrong? I'd like to not rely on android-studio for development.
