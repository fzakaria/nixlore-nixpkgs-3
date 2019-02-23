From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: make symlinks in `/etc` relative (except `/etc/static`)
Date: Sat, 23 Feb 2019 07:40:42 +0000
Message-ID: <54980.c466626133@nixpkgs.nixlore.dev>
In-Reply-To: <54980@nixpkgs.nixlore.dev>
References: <54980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54980#issuecomment-466626133
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill you were correct.

I've spent a few hours trying to make this coversion `/etc/udev/rules.d` -> `../static/udev/rules.d` -> `/etc/static/udev/rules.d`, but failed. Perl explicitly warns that
```
/etc/udev/../static/udev/rules.d
``` 
isn't same as 
```
/etc/static/udev/rules.d
```
and none of it's primitives resolve `..` without taking symlink realpath. And realpath doesn't work, because `/etc/static` is itself tree of symlinks, so `/etc/static` realpath and `/etc/static/udev/rules.d` realpath are different.

I tend to reverting this PR, until I can figure out what is the most appropriate way to fix this. :(
