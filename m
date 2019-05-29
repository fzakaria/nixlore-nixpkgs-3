From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firejail: 0.9.58.2 -> 0.9.60
Date: Wed, 29 May 2019 06:42:30 +0000
Message-ID: <62186.r243063397@nixpkgs.nixlore.dev>
In-Reply-To: <62186@nixpkgs.nixlore.dev>
References: <62186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62186#pullrequestreview-243063397
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't run for me in nix-review as it tries to create a directory inside /run.

```
[nix-shell:~/tmp]$ firejail 
Error mkdir: util.c:1025 create_empty_dir_as_root: Permission denied

[nix-shell:~/tmp]$ 

stat("/run", {st_mode=S_IFDIR|0755, st_size=600, ...}) = 0
stat("/run/firejail", 0x7ffcfbfdeac0)   = -1 ENOENT (No such file or directory)
stat("/run/firejail", 0x7ffcfbfde780)   = -1 ENOENT (No such file or directory)
mkdir("/run/firejail", 0755)            = -1 EACCES (Permission denied)
dup(2)                                  = 3
fcntl(3, F_GETFL)                       = 0x8002 (flags O_RDWR|O_LARGEFILE)
fstat(3, {st_mode=S_IFCHR|0620, st_rdev=makedev(0x88, 0), ...}) = 0
write(3, "Error mkdir: util.c:1025 create_"..., 69Error mkdir: util.c:1025 create_empty_dir_as_root: Permission denied
) = 69
close(3)                                = 0
setresuid(-1, 0, -1)                    = -1 EPERM (Operation not permitted)
setresgid(-1, 0, -1)                    = -1 EPERM (Operation not permitted)
getpid()                                = 26427
unlink("/run/firejail/bandwidth/26427-bandwidth") = -1 ENOENT (No such file or directory)
unlink("/run/firejail/network/26427-netmap") = -1 ENOENT (No such file or directory)
unlink("/run/firejail/name/26427")      = -1 ENOENT (No such file or directory)
unlink("/run/firejail/x11/26427")       = -1 ENOENT (No such file or directory)
unlink("/run/firejail/profile/26427")   = -1 ENOENT (No such file or directory)
exit_group(1)                           = ?
+++ exited with 1 +++
```
