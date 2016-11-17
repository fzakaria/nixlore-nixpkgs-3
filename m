From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/lib/make-disk-image: performance regression since 16.03
Date: Thu, 17 Nov 2016 10:04:23 +0000
Message-ID: <20471.c261205477@nixpkgs.nixlore.dev>
In-Reply-To: <20471@nixpkgs.nixlore.dev>
References: <20471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20471#issuecomment-261205477
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The performance regression is real. This is on EC2:

16.03:

```
1.33user 0.75system 8:14.34elapsed 0%CPU (0avgtext+0avgdata 252760maxresident)k
0inputs+0outputs (0major+67380minor)pagefaults 0swaps
```

16.09:

```
1.69user 1.11system 31:05.59elapsed 0%CPU (0avgtext+0avgdata 291044maxresident)k
0inputs+0outputs (0major+77253minor)pagefaults 0swaps
```

I suspect that `nixos-install` just takes way longer than `cp`.
