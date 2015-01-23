From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ng: utf8-string wrong sha
Date: Fri, 23 Jan 2015 16:19:58 +0000
Message-ID: <5920.c71218347@nixpkgs.nixlore.dev>
In-Reply-To: <5920@nixpkgs.nixlore.dev>
References: <5920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5920#issuecomment-71218347
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, when an `editedCabalFile` hash is out of sync, then you can determine the correct one by running:

```
curl http://hackage.haskell.org/package/utf8-string-0.3.8/utf8-string.cabal | sha256sum
```

It's okay to edit `hackage-packages.nix` manually for this kind of update if it's urgent.
