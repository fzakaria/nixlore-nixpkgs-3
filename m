From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: split name into pname/version for unstable packages
Date: Sun, 17 May 2020 18:57:52 +0000
Message-ID: <88023.c629844186@nixpkgs.nixlore.dev>
In-Reply-To: <88023@nixpkgs.nixlore.dev>
References: <88023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88023#issuecomment-629844186
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> explicitly says it should be part of the package name and not the version

That's not what the documentation says, it only says the `name` should be `pkgname-unstable-2014-09-23` - it does not say where the `unstable` comes from, whether from `pname` or `version`.

And AFAIK there is no consensus yet (as confirmed by @jtojnar on IRC).

```
$ rg 'pname.*unstable' | wc -l
112
$ rg 'version.*unstable' | wc -l
316
```

Currently, there are at least 3 options being discussed:

a) `pname = "foo-unstable"; version = "YYYY-MM-DD";`
b) `pname = "foo"; version = "unstable-YYYY-MM-DD";`
c) `pname = "foo"; version = "YYYY-MM-DD-unstable";`
... + some others (such as introducing `unstable = true;` or `unofficial = true;` flags)

My intention with this change is to untangle `name` into `pname` and `version` in unstable packages and make the transition to whichever option easier.

If there is a strong opposition against b) option in this PR, I will rework it to be in a) format. I am fine with both options, honestly.
