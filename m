From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` married to NixOS
Date: Sat, 09 Mar 2019 14:58:11 +0000
Message-ID: <57123.c471186589@nixpkgs.nixlore.dev>
In-Reply-To: <57123@nixpkgs.nixlore.dev>
References: <57123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57123#issuecomment-471186589
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, changes in metrics of `nix-env -f . -qaP --drv-path --out-path` between the parent of 570aed4b46916551da969c4daeef0322461ac2fe and this HEAD:

Before:

```
time 47.205 s
maxresident 4264000 KiB
allocations 6007093832 B
values 80800261
```

After:

```
time 47.047 s
maxresident 4241936 KiB
allocations 5956525992 B
values 79612951
```

I wouldn't believe the time metric, it's too random, but the rest are most certainly valid.

So, despite adding type checking to `nixpkgs.config` I _improved_ all the things :]
