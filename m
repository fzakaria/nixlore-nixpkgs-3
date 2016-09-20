From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pin packages to python2
Date: Tue, 20 Sep 2016 18:08:08 +0000
Message-ID: <18203.c248383765@nixpkgs.nixlore.dev>
In-Reply-To: <18203@nixpkgs.nixlore.dev>
References: <18203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18203#issuecomment-248383765
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by the way, you might want to use the following for `nmap`.

```
let
  pythonEnv = python2.withPackages( ps: with ps; [ ] ++ optionals graphicalSupport [ pygtk pysqlite pygobject2 pycairo ]);
in ...
  buildInputs =  [ libpcap pkgconfig openssl ] ++ optionals pythonSupport pythonEnv ++ optionals graphicalSupport [ libX11 gtk2 ];
```

You should then be able to remove the `wrapProgram`. Anyway, if you would make these changes, please do make it a separate commit.
