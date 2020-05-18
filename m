From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Mon, 18 May 2020 09:32:35 +0000
Message-ID: <88023.c630064002@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-630064002
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are also a fair number of packages which use `name` and have a version that is a date but don't have `"unstable"` in `name` at all (some of these are false positives, though):

```
$ rg 'name *=.*[0-9]{4}-?[0-9]{2}-?[0-9]{2}"' | grep -v unstable | wc -l
184
```

These should probably be cleaned up at some point too.

There may also be some packages which use `pname` and `version` and are missing the `"unstable"`, too, but a simple grep wouldn't suffice to find them all, I guess, since `pname` and `version` don't need to be specified in textually adjacent locations or even in the same file in general.
