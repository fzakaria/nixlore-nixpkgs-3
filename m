From: "outergod" <outergod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Thu, 08 Dec 2016 19:41:15 +0000
Message-ID: <14697.c265834690@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-265834690
X-GitHub-Login: outergod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For `getent passwd $USER`, my version of glibc first attempts to open
```
/run/nss-modules/4iszg1mhyd5pimxm06x28xyq1nv60swr-glibc-2.24/per-user/1000/libnss_files.so.2
/run/nss-modules/4iszg1mhyd5pimxm06x28xyq1nv60swr-glibc-2.24/system/libnss_files.so.2
```
If getent has the setuid flag set, it only looks for
```
/run/nss-modules/4iszg1mhyd5pimxm06x28xyq1nv60swr-glibc-2.24/system/libnss_files.so.2
```

`4iszg1mhyd5pimxm06x28xyq1nv60swr-glibc-2.24` is identical with the store path of the same version of glibc built. Since resolving the user name of the calling process would cause infinite recursion, I'm only using `getuid ()` for the per-user paths.
I had to switch to using `getauxval (AT_SECURE)` as `__libc_enable_secure` does only seem to get set under different circumstances.

Next up is making SSSD install its module into the new location and testing it. I'm still wondering whether I should create a new pull request..?
