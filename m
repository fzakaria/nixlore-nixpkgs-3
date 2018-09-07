From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: Improve overrideExisting implementation
Date: Fri, 07 Sep 2018 22:03:31 +0000
Message-ID: <46336.c419577949@nixpkgs.nixlore.dev>
In-Reply-To: <46336@nixpkgs.nixlore.dev>
References: <46336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46336#issuecomment-419577949
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yay for referential equality.

I think the existing example is a bit misleading, I think putting these consecutive ones is better:

```
overrideExisting {} { a = 1; }
=> {}
overrideExisting { b = 2; } { a = 1; }
=> { b = 2; }
overrideExisting { a = 3; b = 2; } { a = 1; }
=> { a = 1; b = 2; }
```

It would also be nice to have these as tests in `lib/tests/misc.nix`.
