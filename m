From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Python: use separate output for tkinter
Date: Wed, 12 Oct 2016 12:44:17 +0000
Message-ID: <19309.c253202931@nixpkgs.nixlore.dev>
In-Reply-To: <19309@nixpkgs.nixlore.dev>
References: <19309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19309#issuecomment-253202931
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh ah, not really sure there. My main issue is that many people probably don't know that tkinter is meant to be bundled with python, and my general approach when I find a failing dependency is to just look for it in pythonPackages. One possibility might be just to put this in pythonPackages:

```
{
  tkinter = error "tkinter isn't quite like other python derivations, so you should refer to it by python.tkinter instead of pythonPackages.tkinter";
}
```

That said, it would be nicest if it could look and feel like a conventional derivation. Either way, you understand the trade-offs here a lot better than I do so I'll trust your judgment on this 😄
