From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jabref: 3.8.1 -> 4.3.1
Date: Fri, 01 Nov 2019 15:15:19 +0000
Message-ID: <72423.c548826249@nixpkgs.nixlore.dev>
In-Reply-To: <72423@nixpkgs.nixlore.dev>
References: <72423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72423#issuecomment-548826249
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build also fails on ofborg.  Did you run `nix-review wip`?  This will only check the *uncommitted* changes:
```
$ nix-review --help
...
    wip         review the uncommited changes in the working tree
```

If you've already committed the changes, then it won't do anything AFAIR.  Personally, I typically run `nix-build -A $attr` manually for the attributes that are changed (or depend on the changes).
