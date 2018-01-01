From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Mon, 01 Jan 2018 01:45:30 +0000
Message-ID: <33106.c354632600@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354632600
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems FTW_MOUNT is not doing what its name implies [...]

Patch above removes `FTW_MOUNT`, so it goes beyond this flag. Also I don't see any logic that would handle that in glibc `nftw` implementation. It seems that some syscalls work differently in mount namespace, or more probably, rather, outside of it: i.e. maybe namespaced mounts are not listable outside of the namespace. That seems to be most logical to me of all explanations so far.

> atexit firing in the child as well as the parent caused the issue [...]

Perhaps: but `nftw` won't return until it recursively removes all files, and parent blocks until child exits, so parent should have nothing to clean up after child. It seems that some syscalls work differently inside child (which is in a mount namespace) and outside in parent (which hasn't called `unshare` and thus doesn't have a mount namespace).

> In any case - thank you for your patience, fixing this and all your work on steam (and all other nixpkgs work) :-) It's very much appreciated! 

No problem! ^_^
