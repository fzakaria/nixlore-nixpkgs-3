From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchbower: ability to fetch local package
Date: Wed, 19 Oct 2016 07:21:45 +0000
Message-ID: <19644.c254732904@nixpkgs.nixlore.dev>
In-Reply-To: <19644@nixpkgs.nixlore.dev>
References: <19644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19644#issuecomment-254732904
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it's easier to use git submodules than support authentication.

Looks like another function might do the job:

```
(fetchbowerLocal "foo" ../foo)
```

This would cause a bower install of `/nix/store/...-foo`. The deps of foo have already been generated and appear in the same nix file.

Does that sound like it could work?

Whatever we do, I don't think it should be too clever, because many new projects use webpack or systemjs rather than bower.
