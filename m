From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs performance regression
Date: Tue, 09 Jun 2015 18:50:45 +0000
Message-ID: <3594.c110462926@nixpkgs.nixlore.dev>
In-Reply-To: <3594@nixpkgs.nixlore.dev>
References: <3594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3594#issuecomment-110462926
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I looked into this, and bisecting was fast enough (about 12 steps between master and the merge-base against 14.12): _8fb54943 add kde-applications-14.12.1_.

On my notebook there's a distinct jump on that single commit &ndash; all I've seen before was faster and all after was slower than the point of jump (from the ~11 commits tried in-between).

```
$ git co 8fb5494309d
$ NIX_PATH= time nix-env -f . -qa > /dev/null
9.10user 0.42system 0:09.54elapsed 99%CPU (0avgtext+0avgdata 569920maxresident)k
0inputs+0outputs (0major+143823minor)pagefaults 0swaps

$ git co HEAD^
$ NIX_PATH= time nix-env -f . -qa > /dev/null
4.41user 0.37system 0:04.79elapsed 99%CPU (0avgtext+0avgdata 567820maxresident)k
0inputs+0outputs (0major+143340minor)pagefaults 0swaps
```

ATM I don't see what makes it so slow, /cc @ttuegel. Just removing `recurseIntoAttrs` for kde doesn't help noticeably for me (though it removes quite a few packages).
