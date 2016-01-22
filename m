From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: idea.*: should not hardcode oraclejdk8
Date: Fri, 22 Jan 2016 20:31:55 +0000
Message-ID: <12555.c174038284@nixpkgs.nixlore.dev>
In-Reply-To: <12555@nixpkgs.nixlore.dev>
References: <12555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12555#issuecomment-174038284
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, found the root cause of this bug.  The crucial line is the following in `ICC_Profile.java` (in openjdk):

``` java
return (f.isFile() && isChildOf(f, dir)) ? f : null;
```

This checks that `GRAY.pf` is indeed in `jre/lib/cmm/`, and guess what this returns with our symlink maze...

As a temporary workaround you can set `IDEA_CLASSPATH=/nix/store/...-openjdk-.../lib/openjdk/jre/lib/cmm` as an extra environment variable.  This manages to hit the only special case in `ICC_Profile` which doesn't have this check, and then intellij works fine with openjdk.

Maybe I can draft a PR to fix this tomorrow.
