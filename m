From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixpkgs: poor mans doc blocks wip / rfc / etc
Date: Sun, 23 Jul 2017 03:44:15 +0000
Message-ID: <27394.c317226633@nixpkgs.nixlore.dev>
In-Reply-To: <27394@nixpkgs.nixlore.dev>
References: <27394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27394#issuecomment-317226633
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I use a similar approach to #23505 in styx to generate library documentation and automatic tests, so far it works pretty well with no visible performance impact, but styx codebase size is nowhere close to nixpkgs.

It is still very basic and makes function declarations a lot more verbose, but having generated documentation and tests can really help.

Example of generated docs: https://styx-static.github.io/styx-site/documentation/library.html
Exemple of a test run (with a voluntary error in the expected result to show interesting output):

```
57 tests run.
- 56 success(es).
- 1 failure(s).

Failures details:

====================
lib.utils.sortBy, example number 1:

code:
---
sortBy "priority" "asc" [ { priority = 5; } { priority = 2; } ]
---

expected:
---
[ {
  priority = 2;
} {
  priority = 3;
} ]
---

got:
---
[ {
  priority = 2;
} {
  priority = 5;
} ]
---
====================
```
