From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add MacVim
Date: Sat, 07 Jun 2014 18:38:08 +0000
Message-ID: <2856.c45417759@nixpkgs.nixlore.dev>
In-Reply-To: <2856@nixpkgs.nixlore.dev>
References: <2856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2856#issuecomment-45417759
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jwiegley Thanks for pointing out the libs' install_name - I was only familiar with rpaths.

Without the manual rpath patching, python dynamically loads just fine, whereas ruby fails. I figured that this might mean that python's install_name was set correctly whereas ruby was set incorrectly, but it appears that they are both set to their full path:

```
$ otool -D $(nix-build '.' -A ruby)/lib/libruby.1.9.1.dylib
/nix/store/925jx0y19fkbxvlk75b5wm0vpk12xs0s-ruby-1.9.3-p484/lib/libruby.1.9.1.dylib:
/nix/store/925jx0y19fkbxvlk75b5wm0vpk12xs0s-ruby-1.9.3-p484/lib/libruby.1.9.1.dylib

$ otool -D $(nix-build '.' -A python)lib/libpython2.7.dylib
/nix/store/7jh0v8358ai13bdhzhnyh90268pjpmai-python-2.7.6/lib/libpython2.7.dylib:
/nix/store/7jh0v8358ai13bdhzhnyh90268pjpmai-python-2.7.6/lib/libpython2.7.dylib
```

(I'm not sure what's up with the duplication...)

So I'm not really sure where to look now. Any suggestions?
