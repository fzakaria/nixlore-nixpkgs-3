From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Fri, 08 Jun 2018 11:53:40 +0000
Message-ID: <41627.c395738199@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#issuecomment-395738199
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think I'm starting to come to the conclusion that dropping pname and/or version from pythonpackages is just a bad idea (people find creative ways to use both), and we should just change the assert to hasSuffix name "${pname}-${version}"

You are referring to the following code:
```nix
  psutil_1 = self.psutil.overrideAttrs (oldAttrs: rec {
    name = "${oldAttrs.pname}-${version}";
    version = "1.2.1";
    src = oldAttrs.src.override {
      inherit version;
      sha256 = "0ibclqy6a4qmkjhlk3g8jhpvnk0v9aywknc61xm3hfi5r124m3jh";
    };
});
```
Here they need to set `name` because they use `overrideAttrs` which overrides the call to `stdenv.mkDerivation`, and creation of name is done in `buildPythonPackage`. Instead, if `overridePythonAttrs` is used, then there would not have been any need for setting `name`.

With your proposed change, `stdenv.mkDerivation` will fix `name`, so then they technically could use `overrideAttrs` and without passing in a custom `name`. So, it's not that dramatic at all. 

If you like to I can have a look at how `buildPython*` needs to be changed. Tomorrow I should have time for it.
