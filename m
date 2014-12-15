From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build master on NixOS
Date: Mon, 15 Dec 2014 01:33:38 +0000
Message-ID: <5335.c66940094@nixpkgs.nixlore.dev>
In-Reply-To: <5335@nixpkgs.nixlore.dev>
References: <5335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5335#issuecomment-66940094
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm strace from curl:

```
open("/nix/store/ps3yvbfk1qb4r2hqvyngz25k71q8p56d-bootstrap-tools/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/etc/ld.so.cache", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/lib/tls/x86_64/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/lib/tls/x86_64", 0x7fffffffbfc0) = -1 ENOENT (No such file or directory)
open("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/lib/tls/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/lib/tls", 0x7fffffffbfc0) = -1 ENOENT (No such file or directory)
open("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/lib/x86_64/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/lib/x86_64", 0x7fffffffbfc0) = -1 ENOENT (No such file or directory)
open("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/lib/libnss_files.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
stat("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-glibc-2.20/lib", 0x7fffffffbfc0) = -1 ENOENT (No such file or directory)
open("/nix/store/ps3yvbfk1qb4r2hqvyngz25k71q8p56d-bootstrap-tools/lib/libnss_dns.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
open("/nix/store/ps3yvbfk1qb4r2hqvyngz25k71q8p56d-bootstrap-tools/lib/libnss_myhostname.so.2", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
```
