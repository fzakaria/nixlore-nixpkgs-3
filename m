From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sauce-connect: 4.3.14 -> 4.3.16
Date: Thu, 23 Jun 2016 09:59:20 +0000
Message-ID: <16449.c228004569@nixpkgs.nixlore.dev>
In-Reply-To: <16449@nixpkgs.nixlore.dev>
References: <16449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16449#issuecomment-228004569
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `sc` is broken on NixOS (and, one would presume, on more pure Darwin systems if those still exist):

```
$ .../bin/sc
bash: .../bin/sc: No such file or directory
$ patchelf --print-interpreter .../bin/sc
/lib64/ld-linux-x86-64.so.2
```

This PR doesn't seem to break anything that wasn't already broken, so merging. Thanks!

Edit: this should be fixed in a0551529633fc2228484c4890cd96247f30f7dfa.
