From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Sat, 12 Dec 2015 14:37:47 +0000
Message-ID: <11557.c164158772@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-164158772
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've read all of this thread now.

#### My TL;DR:

Only considering this **nixpkgs** repository:
- Signing any (written) agreements seems really out of question. It would scare off half the contributors at least.
- We don't want to enforce any (copy) rights. (The current MIT license is close to this.)
- Slight danger of the current state: companies might fear to use nixpkgs (and potentially contribute back afterwards) because of not completely legally clear copyright status. I suppose this is the only thing that can be improved nontrivially, but even after reading this thread I'm personally not certain how to do it without complicating the process of contribution.

---

> Personally, I still think that for the nixpks repo it would be easier and better to have people write their copyright notices in just the files that they edited (since they are supposed to add their name in the maintainers field under meta anyway).

It's debatable which of the changes are too simple, but it's not just maintainers that make edits. We might get nontrivial overhead, e.g.:

```
$ git log --author 'vcunat@' --name-only --oneline closure-size | grep -v '^[0-9a-f]\{7,10\} ' | sort -u | wc -l
2138
$ git log --author 'Dolstra' --name-only --oneline closure-size | grep -v '^[0-9a-f]\{7,10\} ' | sort -u | wc -l
8911
$ git ls-files | wc -l
9111

$ git log --pretty=format:%aE pkgs/top-level/all-packages.nix | sort -u | wc -l
505
```

And it's not clear to me what happens legally when someone doesn't add oneself. It seems a state between the current one and "the ideal one" (exact copyright holder lists).

> _I thought that open source projects are free of law stuff.. Damn bureaucracy._

Nixpkgs is on the simpler side of open-source. There are also those handling copylefting, DRM-like stuff, patents, trademarks, etc...
