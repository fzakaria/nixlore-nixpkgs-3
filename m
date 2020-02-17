From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ZERO Hydra Failures 20.03
Date: Mon, 17 Feb 2020 22:49:00 +0000
Message-ID: <80379.c587182318@nixpkgs.nixlore.dev>
In-Reply-To: <80379@nixpkgs.nixlore.dev>
References: <80379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80379#issuecomment-587182318
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like all nixosTests on i686 are failing because of a test in python aiohttp: https://hydra.nixos.org/build/112800138/nixlog/390/tail.

The problem is
```
>> int(4575744000.0).bit_lenght()
33
```
which can't be represented on i686 time_t.

Should we silence the test on 32bit platforms?
