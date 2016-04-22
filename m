From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Fri, 22 Apr 2016 09:27:35 +0000
Message-ID: <14697.c213351819@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-213351819
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > searching such potentially large folders for libraries is bound to lead to problems.
> 
> Can you elaborate on this? glibc on other linux systems searches /lib and /usr/lib for libnss_\* libraries, [...]

The problem is that AFAIK adding stuff into `ld.so.cache` makes it look into the folders when loading _any_ libraries. With nix we almost always run against exactly the same versions of libraries that we build against. It's not good to allow changing all linkage inadvertently by a `nix-env` command.

> Is there some way to get glibc to depend on sssd

That's standard bootstrapping problem. It should be doable by changes to http://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/linux/default.nix, but it would certainly seem better to have a solution that doesn't involve a mass rebuild when switching sssd on/off.

---

I anticipate a couple options:
1. libGL-like solution, i.e. let NixOS extend `$LD_LIBRARY_PATH` by a directory with libnss plugins symlinked into place.
2. Patch glibc to add a special environment variable containing a directory or list of full paths or something like that.

But one should consider:
- security implications &ndash; any user can override such variables;
- what will happen in case of version mismatch, i.e. when the plugins are loaded by a glibc version completely different from the one it built against.
