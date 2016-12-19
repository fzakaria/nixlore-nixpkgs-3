From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Deterministic initramfs
Date: Mon, 19 Dec 2016 00:45:41 +0000
Message-ID: <21273.c267859732@nixpkgs.nixlore.dev>
In-Reply-To: <21273@nixpkgs.nixlore.dev>
References: <21273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21273#issuecomment-267859732
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding inode numbers, https://github.com/libarchive/libarchive/wiki/ManPageCpio5 says
>  dev, ino
    The device and inode numbers from the disk. These are used by programs that read cpio archives to determine when two entries refer to the same file. Programs that synthesize cpio archives should be careful to set these to distinct values for each entry.

Thus, setting different `ino` would indicate that two files are distinct even if they were originally hardlinked (i.e., the same file).

It also says
> Hardlinked files are not given special treatment; the full file contents are included with each copy of the file.

My reading of that is that the only difference is in the archive header, not the actual payload.

(In the description of the new ascii header format it says hardlinked files are handled by setting the filesize to 0; I assume they're referring to the filesize header field and that the actual files themselves are still included as before).

(EDIT: ofc, seeing as we're creating files using the new ascii header format, it seems like messing with inos to avoid stuff being marked as hardlinks would be the wrong way to go about it, but then I guess that's not the primary purpose of the remapping).
