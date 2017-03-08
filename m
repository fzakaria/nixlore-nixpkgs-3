From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: fix Perl shebangs
Date: Wed, 08 Mar 2017 10:43:31 +0000
Message-ID: <23631.c285008186@nixpkgs.nixlore.dev>
In-Reply-To: <23631@nixpkgs.nixlore.dev>
References: <23631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23631#issuecomment-285008186
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

without this fix, it relies on bash interpreting things without a shebangs as bash scripts, which not only breaks under non-bash shells, but also breaks anything just `exec`ing it
```
edef@cheetah ~> head -n3 /nix/store/i47ipbl3qk1512m9bppacksw48qnzvik-verilator-3.900/bin/verilator
: # -*-Mode: perl;-*- use perl, wherever it is
eval 'exec perl -wS $0 ${1+"$@"}'
  if 0;
```
