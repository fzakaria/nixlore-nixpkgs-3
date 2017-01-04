From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildFHSUserEnv chroot, openjdk, statically-linked libraries in .so's, clang, and the procedure linkage table
Date: Wed, 04 Jan 2017 10:54:18 +0000
Message-ID: <21606.c270345029@nixpkgs.nixlore.dev>
In-Reply-To: <21606@nixpkgs.nixlore.dev>
References: <21606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21606#issuecomment-270345029
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can this be reproduced without building all the AOSP? I've successfully built and ran unit tests for Conscrypt (standalone) in a chrootenv. I don't remember anything specific which we do that can cause this (in my knowledge symbols can't be overridden with anything short of `LD_PRELOAD` -- and I haven't even imagined that _statically linked_ PIC code can be affected with this!).
