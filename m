From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tkinter problem on darwin
Date: Tue, 21 Mar 2017 12:41:27 +0000
Message-ID: <10667.c288066422@nixpkgs.nixlore.dev>
In-Reply-To: <10667@nixpkgs.nixlore.dev>
References: <10667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10667#issuecomment-288066422
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following works:
```
#! /usr/bin/env nix-shell
#! nix-shell -i python3 -p 'python3.withPackages(ps:[ps.tkinter])'

import tkinter
top = tkinter.Tk()
top.mainloop()
```

At least, on NixOS
