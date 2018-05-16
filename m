From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: proposal/idea: setup-hook that scans for "unexpected" NT_GNU_ABI_TAG values
Date: Wed, 16 May 2018 18:08:58 +0000
Message-ID: <40578.c389613623@nixpkgs.nixlore.dev>
In-Reply-To: <40578@nixpkgs.nixlore.dev>
References: <40578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40578#issuecomment-389613623
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm. Well AFAICT on master and staging "glibc" itself at least doesn't seem to be this way-- nor does the first thing I tried, "gzip":

```console
$ readelf -n /nix/store/l1cq6ybv11ps2hdfp708j5fvx4rn3crx-glibc-2.27-bin/bin/iconv

Displaying notes found in: .note.ABI-tag
  Owner                 Data size	Description
  GNU                  0x00000010	NT_GNU_ABI_TAG (ABI version tag)
    OS: Linux, ABI: 2.6.32

Displaying notes found in: .note.gnu.build-id
  Owner                 Data size	Description
  GNU                  0x00000014	NT_GNU_BUILD_ID (unique build ID bitstring)
    Build ID: 582bb51aa6f6cd6ab6a0607dd649c413a5c39963
```

```console
$ readelf -n /nix/store/cvs1nka6x25k7w20jii2srymlx9njy4s-gzip-1.9/bin/gzip

Displaying notes found in: .note.ABI-tag
  Owner                 Data size	Description
  GNU                  0x00000010	NT_GNU_ABI_TAG (ABI version tag)
    OS: Linux, ABI: 2.6.32
```

So maybe we fixed this or something? Or am I looking at the wrong paths?
