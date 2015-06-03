From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-git shows bizarre error with a particular repo
Date: Wed, 03 Jun 2015 08:47:15 +0000
Message-ID: <8136.c108250672@nixpkgs.nixlore.dev>
In-Reply-To: <8136@nixpkgs.nixlore.dev>
References: <8136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8136#issuecomment-108250672
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git ls-remote` on that repo shows this:

```
2a715fc2c7079a1ad158c08d1f595381959f8a3a    refs/tags/v0.1.1
99ac59c936dd873481f28ee440e45b3477bd4aea    refs/tags/v0.1.1^{}
```

So `nix-prefetch-git` tries to pass `refs/tags/v0.1.1^{}` to `git fetch`, which it doesn't understand as evidenced by `fatal: Invalid refspec '+refs/tags/v0.1.1^{}'`.

A simple fix would be to just drop the `^{}`, since that syntax just dereferences any tags and fetching `refs/tags/v0.1.1` in that example would work just as well.
