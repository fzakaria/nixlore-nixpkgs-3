From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio can't work with read-only sdk from nixstore
Date: Mon, 04 Jul 2016 12:23:40 +0000
Message-ID: <14903.c230278575@nixpkgs.nixlore.dev>
In-Reply-To: <14903@nixpkgs.nixlore.dev>
References: <14903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14903#issuecomment-230278575
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/8650#issuecomment-205060988. Basically use `buildFHSChrootEnv` to create a chroot environment that looks like Debian and run Android Studio and `android` inside it. It is possible to do this as a package in nixpkgs, but I haven't found how yet. Steam seems to use a similar scheme, so that would be a first step.

The chroot will allow the use of binaries like `mksdcard` without patching. When that works, it should be possible to use `android` for package management. I'd set `ANDROID_HOME` to your home directory (probably `~/.android`) or some other user-writable directory and let `android` figure out its dependencies on its own.

This is far from ideal what you want on NixOS, but I don't see a practical alternative. Handling dependencies of Android in NixOS (like how it is packaged right now) seems like maintenance hell. A lot needs to be patched to get the IDE working: both Android Studio and `android` can be used to handle Android packages, so they both need to be patched. In addition any binary that `android` downloads needs to be patched with the right rpaths to the right versions of libraries. Making `android` and Android Studio handle the dependencies themselves seems like a more practical solution.
