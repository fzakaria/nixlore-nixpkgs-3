From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: single binary build
Date: Tue, 05 Jul 2016 13:35:29 +0000
Message-ID: <16406.c230479698@nixpkgs.nixlore.dev>
In-Reply-To: <16406@nixpkgs.nixlore.dev>
References: <16406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16406#issuecomment-230479698
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have to make interpreter specific wrapper backends, as @edolstra suggested back in 2013[1]:

```
An alternative that I've been thinking about is to make wrapProgram smarter by
giving it interpreter-specific backends.  For instance, if the program to be
wrapped is a shell script, we don't need to generate a wrapper: we can just add
some lines to be top of the shell script.  Likewise for other interpreted
languages.  It may even be possible for ELF executables (patchelf could override
the main() function to do some setenv() calls).
```

[1] http://nix-dev.science.uu.narkive.com/OZEZqVpZ/a-generic-wrapper-method-possibly#post5
