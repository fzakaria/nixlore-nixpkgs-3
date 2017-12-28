From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Thu, 28 Dec 2017 14:53:07 +0000
Message-ID: <33106.c354300301@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354300301
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still unclear why this seems to be only reproducible on my system but just to confirm - this looks to be fixed after the change that was applied in master.

Also it seems like part of the issue could have been `FTW_MOUNT` not preventing descending into the folders bind mounted into the chroot, for the bind mounts that reside on the same filesystem / device. Looking at https://sourceware.org/git/?p=glibc.git;a=blob;f=io/ftw.c;h=6cca0e4cbc30835f5f298be0cd9e350c80791085;hb=HEAD the check is performed on `st_dev` of the folder to be traversed, and `st_dev` of the initial directory, and I believe those would be the same for bind mounts originating from the same filesystem (unless I misunderstood the code).
