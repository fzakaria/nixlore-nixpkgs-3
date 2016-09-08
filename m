From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustracer: 1.2.10 -> 1.2.10-master-160831
Date: Thu, 08 Sep 2016 10:26:05 +0000
Message-ID: <18423.c245556908@nixpkgs.nixlore.dev>
In-Reply-To: <18423@nixpkgs.nixlore.dev>
References: <18423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18423#issuecomment-245556908
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please take a look at the naming conventions regarding git revisions: https://nixos.org/nixpkgs/manual/#sec-package-naming

```
If package is fetched from git's commit then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also add "git" to the name - e.g., "pkgname-git-2014-09-23".
```

If `rustdt` needs a specific (unreleased) version we should add it independently of the normal `pkgs.racer`. Nixpkgs should not contain random unstable (git) revisions as they tend to get orphaned very quickly (who knows if `1.11.0` after `2016-08-31`?)
