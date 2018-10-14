From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] generators: make toPretty handle floats correctly
Date: Sun, 14 Oct 2018 12:17:14 +0000
Message-ID: <48328.c429621727@nixpkgs.nixlore.dev>
In-Reply-To: <48328@nixpkgs.nixlore.dev>
References: <48328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48328#issuecomment-429621727
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m not sure it is possible to handle floats “correctly” in nix, because they are implemented very, very, very badly.

```
2.1111111111111111 == "2.111111"
```

So I’d rather abort when somebody tries to apply `toPretty` to them in any way.
