From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to patch a program which relies on /proc/[pid]/exe?
Date: Sun, 16 Apr 2017 19:11:39 +0000
Message-ID: <24955.c294368634@nixpkgs.nixlore.dev>
In-Reply-To: <24955@nixpkgs.nixlore.dev>
References: <24955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24955#issuecomment-294368634
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeremejevs yes, that'd be the general idea. Though in this case some care is needed, as it seems the `Readlink` procedure allocates storage for the pathname, so I expect you couldn't simply blindly replace it. Something like `char child_exe[] = "$out/bin/xterm"` might work (to be clear, it should look like `char child_exe[] = "/nix/store/.../bin/xterm";` in the patched source file).

The problem with a standalone patch in this case is that it has to be created prior to the build so it must use a placeholder value for `$out`  which you then substitute at build time after applying the patch.
An alternative would be to use two sed subsittutions, one to delete the original declaration and one to replace the `Readlink` thing with a static declaration.

I've no idea if it's possible to somehow make `/proc/self/exe` point to the wrapper itself, as it does an implicit `exec` on the unwrapped binary.
