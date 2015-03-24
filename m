From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Easy to check to be unquestionably good changes
Date: Tue, 24 Mar 2015 22:24:58 +0000
Message-ID: <6968.c85718570@nixpkgs.nixlore.dev>
In-Reply-To: <6968@nixpkgs.nixlore.dev>
References: <6968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6968#issuecomment-85718570
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a pity because
a) it is non-modular, e.g. a NixOS module may need a package with some specific feature, if it overrides the package and I override the same package, no one can guarantee what will happen.
b) I'm working my way into making nixpkgs.config to be as usable as NixOs so that setting

```
nixpkgs.config.common.wirelessSupport = true;
```

would configure all the packages that support this option. Much better than overrides IMHO.
