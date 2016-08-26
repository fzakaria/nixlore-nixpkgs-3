From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Install of python3.5-jupyter-1.0.0 fails on mac
Date: Fri, 26 Aug 2016 20:47:42 +0000
Message-ID: <17902.c242847492@nixpkgs.nixlore.dev>
In-Reply-To: <17902@nixpkgs.nixlore.dev>
References: <17902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17902#issuecomment-242847492
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess for darwin builds we should peek at homebrew: 
I think the following patch replaces the stack_size line: `LINKFORSHARED="-Wl,-stack_size,1000000 $LINKFORSHARED"`
https://github.com/Homebrew/homebrew-core/blob/master/Formula/python3.rb#L219

This should get rid of the stack_size stuff:

```
  prePatch = optionalString stdenv.isDarwin ''
    substituteInPlace configure --replace '`/usr/bin/arch`' '"i386"'
    substituteInPlace configure --replace '-Wl,-stack_size,1000000' ' '
  '';
```

I will test if this change makes it easier to get the `pygobject3` to work. Of course this could break other stuff... (Testing this on: https://github.com/knedlsepp/nixpkgs/commits/fix-python3.5-jupyter-1.0.0)
