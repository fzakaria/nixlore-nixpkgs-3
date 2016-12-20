From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] Preview: deterministic build
Date: Tue, 20 Dec 2016 15:06:12 +0000
Message-ID: <2281.c268266144@nixpkgs.nixlore.dev>
In-Reply-To: <2281@nixpkgs.nixlore.dev>
References: <2281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2281#issuecomment-268266144
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been going through most of these.  A brief summary so far:

I think the following are obsolete
- smartmontools passes `nix-build --check` & the string that is patched out
  in https://github.com/NixOS/nixpkgs/pull/2281/commits/fd1101ab949606f1c2b808432aa15329200321ab
 no longer occurs in the source.
- glibc currently contains a patch that removes datetime from nscd
- the openldap patch is no longer relevant, I think, the build no longer skips
  elf patching & the build passes `--check`
- groff and opensp pass `--check` on my end
- the improvement to the linux stdenv are at least partially covered (strip is called with --deterministic-archives)

The following need more work
- syslinux fails `--check`, but the patch in this PR is insufficient
- as reported previously, the manual is still indeterministic

I've not looked at libgpg-error, busybox, python, perl, or the gcc stuff, nor the general libfaketime support.
