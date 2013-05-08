From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] experimental/multiple-versions-in-one-file
Date: Wed, 08 May 2013 13:27:07 +0000
Message-ID: <310.c17605273@nixpkgs.nixlore.dev>
In-Reply-To: <310@nixpkgs.nixlore.dev>
References: <310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310#issuecomment-17605273
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it a bit, is there any reason why you can't write it like this:

```
foo-2 = stdenv.mkDerivation (common // {
  src = fetchurl ...;
});

foo-git = stdenv.mkDerivation (common // {
  src = fetchurl ...;
  preConfigure = "autogen.sh"; 
  buildInputs = [automake autoconf libtool];
});

common = {
  ...
};
```

Note there's no passing around of weird version arguments like "2.0", and no use of .override that leads to a fragile base class problem.
