From: "telent" <telent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "ar: command not found" in cross-compiling glibc-2.26-75-armv6l-unknown-linux-gnueabihf-armv6l-unknown-linux-gnueabihf
Date: Wed, 27 Dec 2017 00:40:12 +0000
Message-ID: <33023.c354029964@nixpkgs.nixlore.dev>
In-Reply-To: <33023@nixpkgs.nixlore.dev>
References: <33023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33023#issuecomment-354029964
X-GitHub-Login: telent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.  I rebased/cherry-picked my actual tree (mips32 embedded stuff) onto said branch and it's working much better  - and has allowed me to significantly clean up the derivation for the kernel.  I look forward to seeing your branch land.

FWIW my work is at https://github.com/obsidiansystems/nixpkgs/compare/02726a2...telent:nixwrt-cross-elegant if you're interested, and contains a few trivial-with-hindsight cross-compilation fixes you might want to look at -

* 04aa606fcd1a56553fbc7fbd5395844d1b306a1a kmod
* 05e07c29ae8de8aa8dc7b31670bdf6d3ed36850e xz
* 35f8b1cfb9c42784831f2eedca208f574b333ebb make-squashfs
* https://github.com/obsidiansystems/nixpkgs/commit/349c78ecfeb720b0f4f1183bf479176ee9611d51#diff-0af3f7dc69c45dcfdaf23aa86c252808 zlib (caution, also some cruft in this commit)
* 29fbc08f7af2c5aeb8ade025acf32dc09c880656 hello

I guess the question is, would you like these as a PR against master, or to cherry-pick them into your branch (perhaps makes it easier for you to avoid conflicts), or should I hold them until after your merge?  Let me know.

---

Next step is working out why my libc has gcc and linux headers as runtime dependency, but that's a separate issue.

```
[dan@loaclhost:~/src/nixwrt]$ nix-store -q --references /nix/store/cmaafly9mrpvdl2z9cl228k9xnfkmfa6-glibc-2.26-75-mipsel-unknown-linux-gnu-mipsel-unknown-linux-gnu |cat
/nix/store/ibxd54g3h666g2dljp5f1vr2jzs5qc39-gcc-6.4.0-mipsel-unknown-linux-gnu-stage-static
/nix/store/z81llg5qxxfjyf4s5y4hdnbpyrd91sz7-linux-headers-4.4.10-mipsel-unknown-linux-gnu
/nix/store/cmaafly9mrpvdl2z9cl228k9xnfkmfa6-glibc-2.26-75-mipsel-unknown-linux-gnu-mipsel-unknown-linux-gnu
```
