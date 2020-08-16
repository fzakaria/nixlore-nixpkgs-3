From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Sun, 16 Aug 2020 10:02:30 +0000
Message-ID: <82743.c674506782@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-674506782
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: I assume we'll revert this merge until the issues get resolved?

This merge also broke Hydra's evaluation of trunk-combined.  It's some kind of interaction with other conditions and I haven't managed to reproduce it locally so far though @samueldr did (maybe this just triggered some Nix bug)... but the merge commit of this PR (6d0a85fe52) won't evaluate on Hydra.nixos.org whereas the parent commit [succeeded](https://hydra.nixos.org/eval/1606980).

The message is
```
error: [json.exception.type_error.302] type must be string, but is null
```
and it [seems likely](https://stuff.samueldr.com/screenshots/2020/08/20200815131229_7pirt09tiir9mvl80oq.png) that it comes from evaluating `nixos/release-combined.nix -A nixos.manual.x86_64-linux`.  Some context was [on IRC yesterday](https://logs.nix.samueldr.com/nixos-dev/2020-08-15#3866497;).
