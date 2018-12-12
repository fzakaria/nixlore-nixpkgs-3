From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package and deps available as a substitutes can't be built from source
Date: Wed, 12 Dec 2018 03:28:46 +0000
Message-ID: <51745.c446448994@nixpkgs.nixlore.dev>
In-Reply-To: <51745@nixpkgs.nixlore.dev>
References: <51745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51745#issuecomment-446448994
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After switching from a single-user, non-root install to a muti-user install (to gain sandboxing), I can confirm that firefox's autoconf-2.64 dependency now correctly builds from source.

As to whether something from /usr contaminated the sandbox build, that's inconclusive. My original build showed the same error message as in #40782:
```
checking for GNU M4 that supports accurate traces... configure: error: no acceptable m4 could be found in $PATH.
GNU M4 1.4.6 or later is required; 1.4.13 is recommended
```
So m4 seemed like a plausible culprit... however, the hosting Debian system doesn't have that installed.
