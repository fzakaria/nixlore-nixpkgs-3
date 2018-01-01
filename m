From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Mon, 01 Jan 2018 00:38:52 +0000
Message-ID: <33106.c354630546@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354630546
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://linux.die.net/man/3/nftw:

> FTW_MOUNT
> If set, stay within the same **file system** (i.e., do not cross mount points).

(emphasis mine) IIUC bind mounts may break the assumption of "same filesystem == same mount point"? So would any filesystem mounted multiple times under different locations.
