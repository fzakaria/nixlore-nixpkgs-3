From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Fri, 21 Sep 2018 15:06:42 +0000
Message-ID: <46032.c423565522@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-423565522
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp 
I'm able to reproduce your problem. Previously I tested without --pure flag and it was a mistake. I'm trying to understand what's going on. `ldd` shows identical dependencies for `_C.cpython-36m-x86_64-linux-gnu.so` library in both environments. 
`strace  -e file  python -c 'import torch' 2>&1 |grep -i cuda` shows identical accesses to library files too.
I stumbled upon a somewhat similar issue: https://github.com/pytorch/pytorch/pull/3455. But its marked as fixed almost a year ago.
