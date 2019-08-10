From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Sat, 10 Aug 2019 12:50:08 +0000
Message-ID: <66346.c520146519@nixpkgs.nixlore.dev>
In-Reply-To: <66346@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-520146519
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I did a mixup there in my last sentence, should've been

> I feel a bit stupid now for having recommended `types.str` for sensitive things all this time

Okay so then it seems that `types.str` vs `types.path` doesn't really matter for sensitive things, I'll apply the changes you suggested @danbst. The only solution for sensitive things would be to have modules use `toString` on it first. Although, this is also a bit of a problem, because it makes it non-trivial to add things to the store explicitly:

```nix
{
  # someOption uses `toString` on its value
  someOption = /foo/bar; # Not in store
  someOption = "/foo/bar"; # Not in store
  someOption = builtins.toPath /foo/bar; # Not in store
  someOption = builtins.toPath "/foo/bar"; # Not in store
  someOption = builtins.path { path = /foo/bar; }; # In store
  someOption = builtins.path { path = "/foo/bar"; }; # In store
}
```

And therefore is also not backwards compatible, so I'd rather not do that in this PR.
