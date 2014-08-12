From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keep libgcc_s.so.1 around in the glibc out dir
Date: Tue, 12 Aug 2014 14:59:52 +0000
Message-ID: <3548.c51926090@nixpkgs.nixlore.dev>
In-Reply-To: <3548@nixpkgs.nixlore.dev>
References: <3548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3548#issuecomment-51926090
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, from the point of closure size, the whole gcc is huge (order of 90MB), but `libgcc_s.so.1` itself is < 100kB and it only depends on glibc (apparently).

@edolstra: What about taking the final glibc, and creating a symlink-wrapper of its tree that additionally contains a _copy_ of `libgcc_s.*`. We could use that result instead of the current glibc, and since _all_ programs have glibc on RPATH, _all_ `libgcc_s` problems should be resolved at once!
