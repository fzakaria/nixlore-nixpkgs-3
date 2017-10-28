From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electrum: excluded plugins into arguments
Date: Sat, 28 Oct 2017 08:20:31 +0000
Message-ID: <30387.c340159157@nixpkgs.nixlore.dev>
In-Reply-To: <30387@nixpkgs.nixlore.dev>
References: <30387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30387#issuecomment-340159157
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are plugins always Python packages? And does a plugin require/constitute an individual package (with dependencies) or multiple independent packages?

You have to make sure Python plugins/packages are build using the same interpreter as the rest of the package. You could solve this with using a lambda:

```
{ ...
, python
, plugins = (ps: with ps; [ keepkey trezor ])
}

let
  p = plugins python.pkgs;
in {
...
... + p;
}
```
At the same, there should ideally be the possibility to use plugins that are not yet part of `python.pkgs`. But that can be done by overriding the Python package set.

Finally, don't over-engineer this :)
