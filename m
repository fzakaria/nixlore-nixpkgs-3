From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-modes: replace melpa-generated with json format + updater in emacs lisp
Date: Tue, 09 Apr 2019 22:19:34 +0000
Message-ID: <59189.c481461653@nixpkgs.nixlore.dev>
In-Reply-To: <59189@nixpkgs.nixlore.dev>
References: <59189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59189#issuecomment-481461653
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer A completely unscientific test:
``` sh
$ time nix-env -f '<nixpkgs>' -qa -A emacsPackagesNg
```
Master:
```
0.78user 0.08system 0:01.72elapsed 50%CPU (0avgtext+0avgdata 290204maxresident)k
0inputs+0outputs (0major+78099minor)pagefaults 0swaps
```
This PR:
```
0.69user 0.07system 0:01.38elapsed 55%CPU (0avgtext+0avgdata 279408maxresident)k
0inputs+0outputs (0major+73315minor)pagefaults 0swaps
```
<hr />
``` sh
$ time nix-instantiate '<nixpkgs>' -A emacsPackagesNg.magit
```
Master:
```
0.48user 0.05system 0:00.58elapsed 92%CPU (0avgtext+0avgdata 143172maxresident)k
0inputs+0outputs (0major+36232minor)pagefaults 0swaps
```
This PR:
```
0.38user 0.04system 0:00.47elapsed 90%CPU (0avgtext+0avgdata 122252maxresident)k
0inputs+0outputs (0major+29041minor)pagefaults 0swaps
```
<hr />

While both of the results from this PR are faster it's imho a negligible difference.
