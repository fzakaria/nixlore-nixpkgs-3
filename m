From: "rened" <rened@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim won't build on OSX
Date: Tue, 30 Sep 2014 12:29:00 +0000
Message-ID: <2667.c57305701@nixpkgs.nixlore.dev>
In-Reply-To: <2667@nixpkgs.nixlore.dev>
References: <2667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2667#issuecomment-57305701
X-GitHub-Login: rened
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had the same problem, but the following steps fixed building `vim` for me. Unfortunately I am not entirely sure which part is the crucial one or if all steps are necessary.
- Reinstalled 10.9.5 on top of my existing system (had to do this for other reasons actually)
- Installed all updates, XCode is at version 6.0.1
- Deleted /nix and reinstalled nix.
- `nix-env -i vim` does not complain anymore about the missing compiler / the stdenv, but has problems with a file from the 10.9 SDK (see https://gist.github.com/jwiegley/8d64da6ad35983a7f4c2)
- I followed the suggestion from https://www.mail-archive.com/macosx-port-dev@openjdk.java.net/msg00215.html and simply commented out the offending bit in `/Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.9.sdk/System/Library/Frameworks/Foundation.framework/Versions/C/Headers/NSUserNotification.h`
- Installing vim works now.

I am new to nix and don't know what could be done to automate the last step from above in a clean way inside the nix expression for vim.
