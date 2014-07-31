From: "vvanpo" <vvanpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plan9port:
Date: Thu, 31 Jul 2014 16:09:42 +0000
Message-ID: <3416.c50780744@nixpkgs.nixlore.dev>
In-Reply-To: <3416@nixpkgs.nixlore.dev>
References: <3416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3416#issuecomment-50780744
X-GitHub-Login: vvanpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question:  why doesn't nix-env build in a chroot?

On the two machines I've tried to build this on, I get different sets of error messages.  On one, which did have /usr/include/X11/IntrinsicP.h, the build completed before this patch.  On the other, which didn't have the aforementioned include, it failed.
Since build systems vary so much, and can choose to read and write from anywhere in the system, why doesn't nix force a consistent build environment by using a chroot?  This way it can eliminate build systems from grabbing dependencies outside of the nix store.
Nix could copy the dependencies into a /tmp chroot, perhaps using the familiar /usr/include/ for includes to appease inflexible build systems.
With the current system, where the build system of each package has access to the entire system, verifiable and consistent builds doesn't seem like a possibility.
