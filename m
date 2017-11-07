From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix praw
Date: Tue, 07 Nov 2017 17:42:14 +0000
Message-ID: <31355.c342563024@nixpkgs.nixlore.dev>
In-Reply-To: <31355@nixpkgs.nixlore.dev>
References: <31355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31355#issuecomment-342563024
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> then `pname` can be inherited as well?

Yes, but wouldn't it be better to go in a different direction? Definition:
```nix
foo = buildPythonPackage rec {
  pname = "foo";
  version = "1.2.3";
  src.sha256 = "adfsdffd";
}
```

Overriding:
```nix
foo.overridePythonAttrs {
  version = "2.1.2";
  src.sha256 = "jdfkdsfksdf";
}
```

Implementation:
```nix
mkPythonDerivation = attrs@{
  name ? "${attrs.pname}-${attrs.version}", # since #31173
  ...
}: let
  src = if !builtins.isAttrs src || lib.isDerivation src then src else fetchPypi (src // {
    pname = src.pname or attrs.pname;
    version = src.version or attrs.version;
  });
in python.stdenv.mkDerivation {}
```

> @orivej was looking at automatically migrating expressions from python-packages.nix to python-modules. I suppose it could be part of that

Yes. I didn't have time on the weekend as I hoped, will try this week.
