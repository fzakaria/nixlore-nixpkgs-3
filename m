From: "victorshoup" <victorshoup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Thu, 19 Jul 2018 21:41:03 +0000
Message-ID: <43679.c406422999@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-406422999
X-GitHub-Login: victorshoup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

So I imagine the problem is the following.
By default, NTL compiles with -march=native, so it will generate instructions
that may only be valid for the machine on which it is compiled.

You may have to configure with NATIVE=off to make the binary
work across different x86 architectures.
While that should work, you should note that many users who use these
binaries will be using very suboptimal builds.

I *strongly* encourage you to provide and encourage users to build NTL from source,
especially if they want truly high performance.

-Victor

> On Jul 19, 2018, at 4:59 PM, Timo Kaufmann <notifications@github.com> wrote:
>
> @victorshoup (hoping that this is the correct github handle for the ntl author)
>
> As I recently emailed you, I'm trying to (well actually did) upgrade ntl for the nix package manager. Unfortunately our build servers are reporting an illegal instruciton during testing:
>
> running tests...............make: *** [makefile:405: check] Illegal instruction
>
> While the build worked fine locally and on our CI. I'm using TUNE=x86 in this case. The documentation says that that "chooses options that should be well suited for most x86 platforms". Could the "most" in that sentence be the cause for that error? Or can you imagine some other cause?
>
> That build server is x86_64-linux. I think its an intel e5620, but I'm not sure about that. If you think its relevant I'll have to see if I can find out.
>
> The other configure flags I'm using are (with $(out) and ${gf2x} expanded to the proper directories):
>
> DEF_PREFIX=$(out)
> SHARED=on
> NATIVE=off
> NTL_GF2X_LIB=on
> GF2X_PREFIX=${gf2x}
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
