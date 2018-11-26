From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/generic/setup.sh: More robust unpacking
Date: Mon, 26 Nov 2018 15:57:21 +0000
Message-ID: <50961.c441690952@nixpkgs.nixlore.dev>
In-Reply-To: <50961@nixpkgs.nixlore.dev>
References: <50961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50961#issuecomment-441690952
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to summarise what I've learned from the previous comment and further perusal of the man pages.

1) --delay-directory-restore may cause high memory usage for large tarbals (many files/directories, not physical size) because the meta-data of all files is retained in memory so the restore can happen once unpacking complete.

2) The default behaviour of tar is good enough to work for a lot of files, but not all, particularly when directories in the archive are read-only or don't have their execute bit set (on a related note, this PR may resolve issue #15527, but I haven't tried it).

   - By default tar _assumes_ the files in an archive are ordered, and can therefore restore directory metadata once all the contents of a directory have been unpacked. In this case, tar will succeed even when directories are read-only. However, the chmod +x on directories is still required, otherwise the "make sources writable" step of the unpack phase will fail.

   - The second case is when files in an archive are not ordered; for example, a directory is unpacked, it's metadata restored, then tar encounters another file later in the archive belonging to the previous directory. In this case, --delay-directory-restore is required to delay permission restoration so the latter file can be added. Without the delayed restore, tar fails.

3) As far as I can tell, tar does not provide a means of modifying the contents of an archive before unpacking. This answer (https://unix.stackexchange.com/a/125487) provides a couple of suggestions. Mounting the archive as a filesystem is one way to modify permissions before unpacking. Presumably that incurs a lot of overhead, especially if a compressed archive is modified.

For reference, the same issue https://github.com/npm/node-tar/issues/7
