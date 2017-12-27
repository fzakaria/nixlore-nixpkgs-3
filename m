From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Wed, 27 Dec 2017 22:44:59 +0000
Message-ID: <33106.c354189127@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354189127
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I observe strange behaviour in the clean up callback. I see it firing and working for a brief period of time before the bind mounts are cleared and trying to clear out contents of those recursively.

I'm not that great with C code and semantics of various syscalls but so far with various experiments I've seen it try to remove a file from within read-only bind mounted /nix/store, and from bind mounted /root. Upon changing permissions on /root to grant read/write/execute access to the user running steam the contents of /root (outside of chroot) were deleted.

I'm not sure what determines the directory traversal order - does it seem plausible it may traverse first through directories owned by the user invoking steam? I have not tried invoking steam as root.
