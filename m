From: "davidar" <davidar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: weechat: ImportError: No module named _sysconfigdata_nd
Date: Sat, 12 Dec 2015 10:44:28 +0000
Message-ID: <11646.c164138511@nixpkgs.nixlore.dev>
In-Reply-To: <11646@nixpkgs.nixlore.dev>
References: <11646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11646#issuecomment-164138511
X-GitHub-Login: davidar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bit which seems to go wrong is

``` python
# This should actually reload the current module
imp.load_module('site',stream,path,descr)
```

which, instead of reloading the module, loads the Debian python library instead of the Nix one.
