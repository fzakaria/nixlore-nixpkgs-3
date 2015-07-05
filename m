From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio/android-sdk: cannot install/upgrade Android SDK packages
Date: Sun, 05 Jul 2015 15:17:06 +0000
Message-ID: <8650.c118631738@nixpkgs.nixlore.dev>
In-Reply-To: <8650@nixpkgs.nixlore.dev>
References: <8650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8650#issuecomment-118631738
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the reply. Too bad there aren't many android devs using nix.
I have tried removing ANDROID_HOME from the wrapper. It seems many of the tools in Android SDK will not work on NixOS out of the box. `mksdcard` is a static binary that fails to run. It is already patched in nixpkgs. `android` (the SDK Manager) doesn't run because it needs additional libraries it cannot find.

I've checked whether it would be possible to let Android SDK Manager from nixpkgs download SDKs to a different directory (HOME/something) instead of deriving the location from its executable. I haven't found a way to do this.
Next best thing is to use nixpkgs/config.nix to make SDKs available to the development environment. Not very practical, but with the current situation of Androids tools there doesn't seem to be another way.

I'll close this for now. If there pops up some option to still be able to do this I'll reopen it again.

Also, I don't mind being a maintainer for android-studio. Should I open a PR?
