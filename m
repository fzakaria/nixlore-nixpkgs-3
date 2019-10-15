From: "sevanspowell" <sevanspowell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: polysemy-plugin: Make plugin available to doctest
Date: Tue, 15 Oct 2019 04:27:20 +0000
Message-ID: <71164.c542030582@nixpkgs.nixlore.dev>
In-Reply-To: <71164@nixpkgs.nixlore.dev>
References: <71164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71164#issuecomment-542030582
X-GitHub-Login: sevanspowell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notes:

Results of adding ":show" flags to doctest (test/TypeErrors.hs):

**:show packages**
```
active package flags: none
```

**:show linker**
```
----- Linker state -----
          Pkgs: [base-4.12.0.0, integer-gmp-1.0.2.0, ghc-prim-0.5.3, rts-1.0]
          Objs: []
          BCOs: []
```

**:show imports**
```
import TypeErrors -- added automatically
import Prelude -- implicit
```

I would expect that these would need to at least have `polysemy-plugin`.

Suggests to me that maybe doctests exe isn't loading the package-db.
