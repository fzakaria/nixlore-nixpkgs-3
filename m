From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install NixOs from another OS: Failed to move "/boot/loader/loader.conf" into place: Operation not permitted
Date: Mon, 10 Sep 2018 12:06:48 +0000
Message-ID: <46098.c419889640@nixpkgs.nixlore.dev>
In-Reply-To: <46098@nixpkgs.nixlore.dev>
References: <46098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46098#issuecomment-419889640
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that confirms it, thanks.

> ````
> openat(AT_FDCWD, "/mnt/boot/loader", O_WRONLY|O_DIRECTORY|O_CLOEXEC|O_TMPFILE) = -1 EOPNOTSUPP (Operation not supported)
> ````

This one is expected, as it is first tries `O_TMPFILE` if it's available. But it isn't on FAT, so it falls back to creating a random filename:

> ````
> getrandom("\212\251\243$\374d>\326", 8, GRND_NONBLOCK) = 8
> openat(AT_FDCWD, "/mnt/boot/loader/.#loader.confa89a3a42cf46e36d", O_WRONLY|O_CREAT|O_EXCL|O_NOCTTY|O_NOFOLLOW|O_CLOEXEC, 0640) = 3
> ````

and later on will try to rename it to the actual name with `renameat2(..., RENAME_NOREPLACE)`:

> ````
> renameat2(AT_FDCWD, "/mnt/boot/loader/.#loader.confa89a3a42cf46e36d", AT_FDCWD, "/mnt/boot/loader/loader.conf", RENAME_NOREPLACE) = -1 EINVAL (Invalid argument)
> ````

But since the kernel doesn't support that, it will fall back to `linkat()` (+ later `unlink()`):

> ````
> linkat(AT_FDCWD, "/mnt/boot/loader/.#loader.confa89a3a42cf46e36d", AT_FDCWD, "/mnt/boot/loader/loader.conf", 0) = -1 EPERM (Operation not permitted)
> ````

which won't work on FAT since it doesn't support hard links. And there is no fallback for that.

So it's an upstream bug which will only trigger on older kernels.
