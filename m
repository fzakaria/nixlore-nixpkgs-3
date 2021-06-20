From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Cockpit
Date: Sun, 20 Jun 2021 23:05:58 +0000
Message-ID: <38161.c864623957@nixpkgs.nixlore.dev>
In-Reply-To: <38161@nixpkgs.nixlore.dev>
References: <38161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38161#issuecomment-864623957
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I considered running the docker container, but it requires [mounting the whole host filesystem](https://github.com/cockpit-project/cockpit-container/blob/21f395c81e12353e8bf5260b8f49ef21292cbee0/atomic-install#L17) and proceeds to modify the host's PAM config. Not something I personally like to see in a docker container...

Back to the Nixpkgs. I was able to use `wrapProgram` so that `cockpit-certificate-helper` has references to coreutils programs and patched the certificate paths to be `/var/lib/cockpit/ws-certs.d`. `autoreconfHook` was added because of patches to `Makefile-ws.am`.

Right now it fails running `ExecStartPre=/nix/store/kk1b9qnh8r5nx9clc4rwbcd9pqxgwi7f-cockpit-244.1/libexec/cockpit-certificate-ensure` with SIGSEGV. I thought it might be systemd's `ProtectSystem=strict` setting, but it does the same outside invocation by systemd.

```
$ strace /nix/store/kk1b9qnh8r5nx9clc4rwbcd9pqxgwi7f-cockpit-244.1/libexec/cockpit-certificate-ensure
...
stat("/etc/gnutls/config", 0x7ffe88a64760) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/var/lib/cockpit/ws-certs.d", O_RDONLY|O_NONBLOCK|O_CLOEXEC|O_DIRECTORY) = 3
fstat(3, {st_mode=S_IFDIR|0755, st_size=2, ...}) = 0
mmap(NULL, 135168, PROT_READ|PROT_WRITE, MAP_PRIVATE|MAP_ANONYMOUS, -1, 0) = 0x7f854a12b000
getdents64(3, 0x7f854a12b040 /* 2 entries */, 131072) = 48
getdents64(3, 0x7f854a12b040 /* 0 entries */, 131072) = 0
munmap(0x7f854a12b000, 135168)          = 0
close(3)                                = 0
--- SIGSEGV {si_signo=SIGSEGV, si_code=SEGV_MAPERR, si_addr=NULL} ---
```

I tried building newer versions of cockpit, but I kept running into
```
Unknown subcommand make_package_lock_json
make[1]: *** [Makefile:9983: package-lock.json] Error 1
```

There are some notes [here](https://github.com/cockpit-project/cockpit/blob/master/HACKING.md#building) that might be helpful.

Here's the latest packaging attempt: https://gist.github.com/cyounkins/c0245db25a96f355f68bb212ecab33f8

Even though I've posted like 4 times in a row, I think I'm done trying to do this. I hope someone else can pick up the effort.
