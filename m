From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntl: 9.11.0 -> 11.2.1
Date: Thu, 19 Jul 2018 20:59:16 +0000
Message-ID: <43679.c406412428@nixpkgs.nixlore.dev>
In-Reply-To: <43679@nixpkgs.nixlore.dev>
References: <43679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43679#issuecomment-406412428
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@victorshoup (hoping that this is the correct github handle for the ntl author)

As I recently emailed you, I'm trying to (well actually did) upgrade ntl for the nix package manager. Unfortunately our build servers are [reporting an illegal instruciton during testing](https://nix-cache.s3.amazonaws.com/log/4yqnn871nv88lyfk2349q1b8fv9m917v-ntl-11.2.1.drv):

```
running tests...............make: *** [makefile:405: check] Illegal instruction
```

While the build worked fine locally and on our CI. I'm using `TUNE=x86` in this case. The documentation says that that "chooses options that should be well suited for most x86 platforms". Could the "most" in that sentence be the cause for that error? Or can you imagine some other cause?

That build server is x86_64-linux. I think its an intel e5620, but I'm not sure about that. If you think its relevant I'll have to see if I can find out.

The other configure flags I'm using are (with `$(out)` and `${gf2x}` expanded to the proper directories):

```
DEF_PREFIX=$(out)
SHARED=on
NATIVE=off
NTL_GF2X_LIB=on
GF2X_PREFIX=${gf2x}
```
