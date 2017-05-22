From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add `*Platform.is*` predicates and alias `stdenv.is*` to `hostPlatform`'s
Date: Mon, 22 May 2017 19:56:36 +0000
Message-ID: <25976.c303203327@nixpkgs.nixlore.dev>
In-Reply-To: <25976@nixpkgs.nixlore.dev>
References: <25976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25976#issuecomment-303203327
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> build/host/target is a GNU thing (autotools, binutils, gcc)

Okay, forgive my ignorance on this.

For those out of the loop here's from the GCC manual:

>There are three system names that the build knows about: the machine you are building on (build), the machine that you are building for (host), and the machine that GCC will produce code for (target).
>
>If build, host, and target are all the same, this is called a native. If build and host are the same but target is different, this is called a cross. If build, host, and target are all different this is called a canadian (for obscure reasons dealing with Canada’s political party and the background of the person working on the build at that time). If host and target are the same, but build is different, you are using a cross-compiler to build a native for a different system. Some people call this a host-x-host, crossed native, or cross-built native. If build and target are the same, but host is different, you are using a cross compiler to build a cross compiler that produces code for the machine you’re building on. This is rare, so there is no common way of describing it. There is a proposal to call this a crossback.

https://gcc.gnu.org/onlinedocs/gccint/Configure-Terms.html
