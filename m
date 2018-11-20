From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] autoPatchelfHook: Fixes/improvements for Android SDK emulator
Date: Tue, 20 Nov 2018 22:53:12 +0000
Message-ID: <50802.c440458078@nixpkgs.nixlore.dev>
In-Reply-To: <50802@nixpkgs.nixlore.dev>
References: <50802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50802#issuecomment-440458078
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seperately specifying libs_i386 and libs_x86_64 here shouldn't be necessary because autoPatchelf will only find compatible libraries or do you see a problem in that approach?

I don't need the separation, although I would find it nicer to write it separately, but that's just a matter of taste. I can live without it.

Basically, the only problem I have is converting this line in the emulator expression:

```bash
export libs_x86_64=$packageBaseDir/lib64:$packageBaseDir/lib64/qt/lib:$libs_x86_64
```
I want autopatchelf to inspect these two directories shown above in addition to the packages that I provide as buildInputs. These two paths translate to: `$out/libexec/android-sdk/emulator/lib64` and `$out/libexec/android-sdk/emulator/lib64/qt/lib` (as you may see, these paths are quite unconventional).

If there's any environment variable (or function) allowing me to provide these paths, so that they get added to the RPATH of the right executables, that will basically fix my problem.
