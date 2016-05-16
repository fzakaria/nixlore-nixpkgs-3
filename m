From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factoryboy: init at 2.6.1
Date: Mon, 16 May 2016 17:44:48 +0000
Message-ID: <15497.c219493236@nixpkgs.nixlore.dev>
In-Reply-To: <15497@nixpkgs.nixlore.dev>
References: <15497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15497#issuecomment-219493236
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.5.7 seems to be the latest version of fake-factory. Therefore, I suggest you update the package. If that breaks `hypthesis1` (the only dependent), then we need to have a `fake_factory_0_2` instead.

I think you can fix the tests by adding

```
checkPhase = ''
  ${python.interpreter} -m unittest faker.tests
'';
```

Aside from that it looks good.
