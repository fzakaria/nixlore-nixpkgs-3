From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fully support large file on x86-32
Date: Sun, 04 Oct 2015 12:25:03 +0000
Message-ID: <10181.c145344243@nixpkgs.nixlore.dev>
In-Reply-To: <10181@nixpkgs.nixlore.dev>
References: <10181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10181#issuecomment-145344243
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat other distros apparently don't have any fix on this. And yes, it happens when you have inodes larger than 4G, and it happens even if you don't have 4G inodes allocated at all, like in my case. I have 8243965 used inodes, but libseccomp.pc has inode 4435956733 thus pkgconfig fails.

In the case of pkgconfig, apparently they got 64bit support in newer versions: https://bugs.freedesktop.org/show_bug.cgi?id=90078 .

So, most of programs are broken, except those that are sensible to this problem. We can keep patching programs individually of course.
