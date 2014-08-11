From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird ld failure on haskell-folds
Date: Mon, 11 Aug 2014 12:55:21 +0000
Message-ID: <3526.c51775742@nixpkgs.nixlore.dev>
In-Reply-To: <3526@nixpkgs.nixlore.dev>
References: <3526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3526#issuecomment-51775742
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported upstream at https://github.com/ekmett/folds/issues/7. We can work around this issue by passing

```
enableSplitObjs = false;
```

for the time being. Not sure why this is happening, though. Looks like a compiler bug!
