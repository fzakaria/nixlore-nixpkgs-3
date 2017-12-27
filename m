From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Wed, 27 Dec 2017 23:33:41 +0000
Message-ID: <33106.c354195936@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354195936
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't trigger this, no matter what I do. I have an invalid symlink in `/`, and in (world-writable) `/root`, and I've tried plain `chrootenv`, `steam-run` and proper `steam`. I only get the strace that I've posted above.

You have something strange going on with your `root` dir:

```
rmdir("/tmp/chrootenvyyX5RA/root") = -1 EBUSY (Device or resource busy)
5592  write(2, "/nix/store/iqh6if4haz9x510q0166mz0k55z26k8l-chrootenv:", 54) = 54
5592  write(2, "chrootenv.c:132: ", 17) = 17
5592  write(2, "nftw(/tmp/chrootenvyyX5RA)", 26) = 26
5592  write(2, ": Device or resource busy", 25) = 25
```

What could that mean? Also, please post your `nix-info -m`.
