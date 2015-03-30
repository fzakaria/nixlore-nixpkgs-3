From: "henrytill" <henrytill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake does not build libraries with fully-specified install name (Darwin)
Date: Mon, 30 Mar 2015 19:27:26 +0000
Message-ID: <6821.c87799576@nixpkgs.nixlore.dev>
In-Reply-To: <6821@nixpkgs.nixlore.dev>
References: <6821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6821#issuecomment-87799576
X-GitHub-Login: henrytill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm @giogadi's findings on Darwin:

Current state of things:

```
$ nix-build -A vid-stab
...
$ otool -D ./result/lib/libvidstab.dylib
./result/lib/libvidstab.dylib:
libvidstab.0.9.dylib
```

After applying fix from #6947, rebased against master:

```
$ nix-build -A vid-stab
...
$ otool -D ./result/lib/libvidstab.dylib
./result/lib/libvidstab.dylib:
/nix/store/f52sh3rw21p949yc66dppbkkkaqzbcgn-vid-stab-0.98b/lib/libvidstab.0.9.dylib
```

And, after re-enabling `vid-stab` in the `ffmpeg` expression, it now finds `libvidstab.dylib`:

```
$ nix-build -A ffmpeg
...
$ otool -L ./result/bin/ffmpeg
./result/bin/ffmpeg:
...
        /nix/store/f52sh3rw21p949yc66dppbkkkaqzbcgn-vid-stab-0.98b/lib/libvidstab.0.9.dylib (compatibility version 0.9.0, current version 0.0.0)
...
```
