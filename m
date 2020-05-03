From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: compute ESP offset from partitions
Date: Sun, 03 May 2020 02:01:37 +0000
Message-ID: <86623.c623042015@nixpkgs.nixlore.dev>
In-Reply-To: <86623@nixpkgs.nixlore.dev>
References: <86623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86623#issuecomment-623042015
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I've discovered something interesting.

If I go back to before https://github.com/NixOS/nixpkgs/pull/86470, the files output are slightly different:

```console
$ cd /some/path/to/nixpkgs/
$ git checkout b7f80f00eff  # an older commit from before https://github.com/NixOS/nixpkgs/pull/86470 was merged in
$ nix-build -A memtest86-efi
$ ls result/
Benchmark  blacklist.cfg  BOOTIA32.efi  BOOTX64.efi  mt86.png  unifont.bin
$ git checkout 15172cf # the commit from this PR
$ nix-build -A memtest86-efi
$ ls result/
blacklist.cfg  BOOTIA32.efi  BOOTX64.efi  mt86.png  unifont.bin
```

It looks like the `Benchmark/` directory is no longer being pulled out from the partition by `mtool`.  This seems to be the case for both this PR (#86623) and the previous PR from @ajs124 (#86470).

After playing around with this for a while, I figured out that passing the `-s` flag to `mcopy` makes it successfully create the `Benchmark/` directory.  

I don't think this `Benchmark/` directory is actually used for anything, so I don't think this is a problem, but it might be a good idea to pass the `-s` flag to `mcopy` in case there ever are subdirectories that contain useful content.
