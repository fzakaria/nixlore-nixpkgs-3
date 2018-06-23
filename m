From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-du: 0.1.2 -> 0.2.0
Date: Sat, 23 Jun 2018 13:49:22 +0000
Message-ID: <42395.c399679782@nixpkgs.nixlore.dev>
In-Reply-To: <42395@nixpkgs.nixlore.dev>
References: <42395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42395#issuecomment-399679782
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is the following:
```
error: reading from file: No such process
```
I fixed it in https://github.com/NixOS/nix/pull/2223 and https://github.com/NixOS/nix/pull/2234
I had only encountered it when building on travis, so I thought this would be fine. Apparently I was wrong...
I see two ways out: overriding nix with the patches of this PR just for nix-du like this https://github.com/symphorien/nix-du/blob/4d59d8105a7526c25c4b1ce383741384674c5f8b/test.nix#L2-L16, or advancing nixUnstable to current master and building nix-du with this nix. What do you think ?
