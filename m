From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enpass backport #21436 to Release 16.09
Date: Thu, 29 Dec 2016 19:13:01 +0000
Message-ID: <21493.c269678270@nixpkgs.nixlore.dev>
In-Reply-To: <21493@nixpkgs.nixlore.dev>
References: <21493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21493#issuecomment-269678270
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things:

1. Backports should be cherry-picked with `-x` 
2. What is the purpose of this update?

Typically these are what we backport:

```
# What to backport:

 - Security patches which aren't major updates
 - If a security patch is a major upgrade, try and find patches to our
   current version which accomplish the same goal. Apply the major
   update to master, and the patches to stable.
 - Bug fixes to applications which, again, aren't major updates.
   Generally be cautious about these.
 - Any updates when the current stable version is utterly broken. A
   key example of this is Spotify, who regularly breaks their old
   versions.
 - Extremely security-sensitive software, in particular Chrome,
   Chromium, Firefox, Thunderbird, and of course the kernel.
```
