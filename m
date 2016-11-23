From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: disable HTTP/2 support
Date: Wed, 23 Nov 2016 12:32:58 +0000
Message-ID: <20639.c262501454@nixpkgs.nixlore.dev>
In-Reply-To: <20639@nixpkgs.nixlore.dev>
References: <20639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20639#issuecomment-262501454
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce

```
$ \time curl --http2 https://cache.nixos.org/nar/1wyksagbra4m12z5qka02jnaylc9w93szg36yxm9h4c93bszr0ci.nar.xz > /dev/null
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 24.7M  100 24.7M    0     0  1143k      0  0:00:22  0:00:22 --:--:-- 1254k
0.16user 0.21system 0:22.18elapsed 1%CPU (0avgtext+0avgdata 6876maxresident)k
0inputs+0outputs (0major+546minor)pagefaults 0swaps

$ \time curl --http1.1 https://cache.nixos.org/nar/1wyksagbra4m12z5qka02jnaylc9w93szg36yxm9h4c93bszr0ci.nar.xz > /dev/null
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 24.7M  100 24.7M    0     0  5715k      0  0:00:04  0:00:04 --:--:-- 5866k
0.10user 0.12system 0:04.44elapsed 5%CPU (0avgtext+0avgdata 6992maxresident)k
0inputs+0outputs (0major+543minor)pagefaults 0swaps
```
