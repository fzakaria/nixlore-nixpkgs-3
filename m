From: "arximboldi" <arximboldi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: macOS libSystem and other libraries haven't been updated since macOS Sierra
Date: Wed, 04 May 2022 08:10:46 +0000
Message-ID: <86299.c1117038038@nixpkgs.nixlore.dev>
In-Reply-To: <86299@nixpkgs.nixlore.dev>
References: <86299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86299#issuecomment-1117038038
X-GitHub-Login: arximboldi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu, I think I mean this one.

I am developing some software for Linux and Mac where I am using Nix to create the development environment.

I am bringing the compiler and MacOS frameworks via the nix shell (I use `darwin.apple_sdk.frameworks...` as dependency on Mac). However, when I try to use some API's that are newer than `10.12` I am having errors.

I think that this is caused by this issue. Plus the fact that somehow the CC wrapper is adding `--min-macos-version=10.12` on Daring systems. Normally I would use some sort of override or overlay combination to work around outdated stuff in `nixpkgs`, but I am not sure how to do this for MacOS frameworks, since they seem to be brought in in very special ways with a fair amount of magic. I think the `min-macos-version` flag can maybe be changed by using a cross-system or changing the `targetSystem` in the CC, but it's still not 100% clear...
