From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve slurm job scheduler packaging
Date: Fri, 27 May 2016 19:26:18 +0000
Message-ID: <15673.c222233347@nixpkgs.nixlore.dev>
In-Reply-To: <15673@nixpkgs.nixlore.dev>
References: <15673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15673#issuecomment-222233347
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not think any-one will need them. Those are libtool files that can be used to use a library (if nothing such as pkg-config files is provided).

I think `slurm` is used for its binaries, not libraries. There is no big point in keeping those files (and they are not necessary if someone needs to link against `libslurm.so`). On the other hand, they do no harm, except for the few bytes the use on disks.

By the way, many distros tend to remove them, even for libraries (see https://wiki.debian.org/ReleaseGoals/LAFileRemoval for debian, https://fedoraproject.org/wiki/Packaging:Guidelines for fedora). I do not know any guideline in Nixpkgs about those, packages usually do not take care about then, so they are kept.
