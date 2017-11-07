From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Fix praw
Date: Tue, 07 Nov 2017 14:50:12 +0000
Message-ID: <31355.c342505510@nixpkgs.nixlore.dev>
In-Reply-To: <31355@nixpkgs.nixlore.dev>
References: <31355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31355#issuecomment-342505510
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej was looking at automatically migrating expressions from `python-packages.nix` to `python-modules`. I suppose it could be part of that or come after it. In any case, it would be nice to do, yes.

I would prefer though that we try to inherit version from `src` automatically. WIth https://github.com/NixOS/nixpkgs/pull/31271 in we can enhance `fetchPypi` to just pass it thru. 

Example:

```
buildPythonPackage = rec {
  pname = "foo";
  src = fetchPypi {
    inherit pname; version = "1.2.3";
    sha256 = "adfsdffd";
  };
}
```
This would make overriding for changing version easier:
```
foo.overridePythonAttrs ({
  src = oldAttrs.src.override {
    version = "2.1.2";
    sha256 = "jdfkdsfksdf";
  };
})
```
