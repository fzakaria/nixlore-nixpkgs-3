From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support libGL in non-NixOS Nixpkgs
Date: Tue, 28 May 2019 20:33:04 +0000
Message-ID: <62169.c496678258@nixpkgs.nixlore.dev>
In-Reply-To: <62169@nixpkgs.nixlore.dev>
References: <62169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62169#issuecomment-496678258
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambrop72 Beat me to the punch :smile:

Yes, it's a frustrating situation. nix-bundle is in the same situation as [AppImage](https://github.com/AppImage/AppImageKit/wiki/Creating-AppImages) IIUC. From the AppImage docs:

> The ingredients used in your AppImage should not be built on a more recent base system than the oldest base system your AppImage is intended to run on. Some core libraries, such as glibc, tend to break compatibility with older base systems quite frequently, which means that binaries will run on newer, but not on older base systems than the one the binaries were compiled on.

But in nix, we want to give people flexibility to use whatever gcc / libc they want. That's a good thing. But the status quo isn't compatible with this.

In my fantasy world, I want libGL.so to be built into a separate process, that apps load and communicate with as a subprocess, so there's no version conflicts and you can use what's on your system. But that seems to be outside of the scope of this issue.
