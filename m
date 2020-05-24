From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lazarus: Unable to compile any program
Date: Sun, 24 May 2020 19:35:12 +0000
Message-ID: <48871.c633283958@nixpkgs.nixlore.dev>
In-Reply-To: <48871@nixpkgs.nixlore.dev>
References: <48871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48871#issuecomment-633283958
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fixed?
There is a different issue right now involving some extraneous linker flags from NIX_LDFLAGS and quoting causing 
```
Build IDE: Exit code 2, Errors: 1
/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ld: warning: /home/user/.lazarus/bin/link.res contains output sections; did you forget -T?
/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ld: cannot find '-rpath: No such file or directory
/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ld: cannot find /nix/store/anvwd9iwqvqj998s01pdv2j7brdwlq9g-lazarus-2.0.8/lib64: No such file or directory
lazarus.pp(165,1) Error: Error while linking
```
but hopefully we'll be fixing that.

During my triage I was able to recompile Lazarus itself and the example program, so that suggests to me things should work.
