From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs search hanging the system
Date: Sun, 22 Feb 2015 14:06:22 +0000
Message-ID: <6515.c75436922@nixpkgs.nixlore.dev>
In-Reply-To: <6515@nixpkgs.nixlore.dev>
References: <6515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6515#issuecomment-75436922
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that behavior sounds like running out of RAM, which can cause heavy lags and killing of larger programs. However, the command should only need half a gigabyte (x86_64-linux, nix-1.8, recent nixpkgs):

```
$ command time nix-env -qa > /dev/null
11.38user 0.77system 0:15.58elapsed 78%CPU (0avgtext+0avgdata 573664maxresident)k
58976inputs+0outputs (12major+144836minor)pagefaults 0swaps
```

The real timing I measured is irrelevant to you, as it's on an SSD (and maybe with partially hot cache).
