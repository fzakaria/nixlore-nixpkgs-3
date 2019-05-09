From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Thu, 09 May 2019 16:48:03 +0000
Message-ID: <24844.c490980855@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-490980855
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried doing the changes suggested above on my desktop system. The patch is [here](https://github.com/ambrop72/nixpkgs/commits/glibc-no-machine-dirs). After a long mass rebuild it booted successfully with no obvious issues. Verified with strace that the behavior is as intended: no checking of machine directories and no `xstat`, e.g.:
```
openat(AT_FDCWD, "/nix/store/d9sxqvvcacd00nimmmnfgvsflqcvwpqb-acl-2.2.53/lib/libcrypto.so.1.0.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/nla5kgmqwi5hnbr7v2ja7x1pwfadqf8p-attr-2.4.48/lib/libcrypto.so.1.0.0", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/nix/store/fwan169di2kgnvf2ig1ssmj4i2c82nyh-openssl-1.0.2r/lib/libcrypto.so.1.0.0", O_RDONLY|O_CLOEXEC) = 3
```

However, there was no difference in execution time of `echo hello` and `konsole -v`, which were 0.004s and 0.085s respectively. So while the library loading was optimized, there was no measurable effect on program startup time on my system at least.
