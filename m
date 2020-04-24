From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nheko: 0.6.4 -> 0.7.1
Date: Fri, 24 Apr 2020 15:18:47 +0000
Message-ID: <85922.c619075044@nixpkgs.nixlore.dev>
In-Reply-To: <85922@nixpkgs.nixlore.dev>
References: <85922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85922#issuecomment-619075044
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One difference I spotted is the use of `boost171` vs `boost172` ( 17x is used here). I tested with boost171 and still the same error. @rnhmjoj what's the meaning of:

```
    "-DBoost_NO_BOOST_CMAKE=TRUE"
```

[here](https://maxwell.ydns.eu/git/rnhmjoj/nheko/src/commit/e3f2eb4d977dc75273ae2b9232bcfe63cd0cfbc1/mtxclient.nix#L19)?

It fixes the issue but it feels hacky to me considering https://github.com/NixOS/nixpkgs/pull/73940 ...
