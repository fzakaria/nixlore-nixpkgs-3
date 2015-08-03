From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 14.12 bootstrapping problems when using nix-1.9
Date: Mon, 03 Aug 2015 20:02:09 +0000
Message-ID: <9105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9105
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If one downloads `stdenv` from binary cache, downloading with that one works, but one is unable to bootstrap (without prefetching manually). Example output:

```
curl: (6) Couldn't resolve host 'tarballs.nixos.org'

trying http://tukaani.org/xz/xz-5.0.7.tar.bz2
Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
Warning: Transient problem: timeout Will retry in 2 seconds. 2 retries left.
Warning: Transient problem: timeout Will retry in 4 seconds. 1 retries left.
curl: (6) Couldn't resolve host 'tukaani.org'
error: cannot download xz-5.0.7.tar.bz2 from any mirror
```

I also tried with bzip2, and it looks the same. Interestingly, just running the bootstrapping curl by hand fetches the files.

Noticed by @devhell on IRC.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9105
