From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Wed, 21 Nov 2018 11:54:21 +0000
Message-ID: <50876.c440637356@nixpkgs.nixlore.dev>
In-Reply-To: <50876@nixpkgs.nixlore.dev>
References: <50876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50876#issuecomment-440637356
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[`enchant`](https://hydra.nixos.org/build/84488057) is somehow broken by the `hunspell` upgrade (reverting fixes the build). Adding `ncurses` also fixes `enchant`, but that's probably not the correct fix (`tinfo` is nowwhere to be found with `hunspell` 1.6.2):
```
/nix/store/j13c9z0z495wxdc97if8z451x53m1j25-binutils-2.30/bin/ld: cannot find -ltinfo
collect2: error: ld returned 1 exit status
```
