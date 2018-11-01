From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidsdk: Re-add emulator
Date: Thu, 01 Nov 2018 13:27:50 +0000
Message-ID: <49515.c435040621@nixpkgs.nixlore.dev>
In-Reply-To: <49515@nixpkgs.nixlore.dev>
References: <49515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49515#issuecomment-435040621
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @clefru I got this error when trying to launch `emulator`:
> 
> ```
> [140623058774912]:ERROR:android/android-emu/android/qt/qt_setup.cpp:28:Qt library not found at /nix/store/ks3zbnxm0kaq1js6cdzxi1ji3q52h6r7-android-sdk-26.1.1/emulator/lib64/qt/lib
> Could not launch '/nix/store/ks3zbnxm0kaq1js6cdzxi1ji3q52h6r7-android-sdk-26.1.1/emulator/qemu/linux-x86_64/qemu-system-x86_64': No such file or directory
> ```

I am aware of that. Looks like the qemu binaries were removed, and moved into a downloadable artefact, see https://developer.android.com/studio/releases/emulator 

I don't understand how to access the artifact, and this needs to be addressed in a separate commit. This PR is solely reverting a change in https://github.com/NixOS/nixpkgs/commit/950608bae0b4fd15d603c5ec4686c170df85a1d3#diff-8732e6195b98297321a5343f293624cfL68
