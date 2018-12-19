From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update macOS frameworks to 10.12
Date: Wed, 19 Dec 2018 22:46:16 +0000
Message-ID: <47678.c448771378@nixpkgs.nixlore.dev>
In-Reply-To: <47678@nixpkgs.nixlore.dev>
References: <47678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47678#issuecomment-448771378
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like I mentioned before, this should be tested on hydra before merging to staging. It causes 8600 breakages and the stdenv is still broken on 10.12 and thus will block the new staging-next until fixed or reverted.

https://hydra.nixos.org/eval/1496326#tabs-now-fail

```
Undefined symbols for architecture x86_64:
  "_fs_snapshot_root", referenced from:
     -reexported_symbols_list command line option
  "_mk_timer_arm_leeway", referenced from:
     -reexported_symbols_list command line option
ld: symbol(s) not found for architecture x86_64
```
