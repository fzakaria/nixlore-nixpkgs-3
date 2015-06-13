From: "Twey" <Twey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sudo nix-channel --update fails on recent unstable-channel
Date: Sat, 13 Jun 2015 12:37:40 +0000
Message-ID: <7669.c111706664@nixpkgs.nixlore.dev>
In-Reply-To: <7669@nixpkgs.nixlore.dev>
References: <7669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7669#issuecomment-111706664
X-GitHub-Login: Twey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Similar issue here with newer versions, even after clearing channel cache:

```
[twey@othala:~]$ sudo rm /nix/var/nix/channel-cache/*

[twey@othala:~]$ sudo nix-channel --update
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  5724  100  5724    0     0  56.8M      0 --:--:-- --:--:-- --:--:-- 56.8M
these derivations will be built:
  /nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv
building path(s) ‘/nix/store/r9qkkfiknfa7ksw1lladbx0kywjcqaz7-nixos-15.06pre64030.e1af50c’
bzip2: (stdin) is not a bzip2 file.
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: This does not look like a tar archive
/nix/store/blyc5sprbm85ph2fmksyhrqislp9j0im-gnutar-1.28/bin/tar: Exiting with failure status due to previous errors
builder for ‘/nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv’ failed with exit code 2
error: build of ‘/nix/store/aba411gcwjqcb0gk8r5n2fvh5pv723vf-nixos-15.06pre64030.e1af50c.drv’ failed
downloading Nix expressions from ‘https://nixos.org/releases/nixos/unstable/nixos-15.06pre64030.e1af50c//nixexprs.tar.xz’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 5535k  100 5535k    0     0  2282k      0  0:00:02  0:00:02 --:--:-- 2282k
unpacking channels...

[twey@othala:~]$ sudo nix-channel --version
nix-channel (Nix) 1.9pre4153_b64988b

[twey@othala:~]$ sudo curl --version
curl 7.42.1 (x86_64-unknown-linux-gnu) libcurl/7.42.1 OpenSSL/1.0.1m zlib/1.2.8 libssh2/1.5.0
Protocols: dict file ftp ftps gopher http https imap imaps pop3 pop3s rtsp scp sftp smb smbs smtp smtps telnet tftp
Features: IPv6 Largefile NTLM NTLM_WB SSL libz TLS-SRP UnixSockets
```
