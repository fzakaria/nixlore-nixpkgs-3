From: "ktf" <ktf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.uproot: init at 2.8.23.
Date: Thu, 26 Apr 2018 08:12:48 +0000
Message-ID: <39120.c384553005@nixpkgs.nixlore.dev>
In-Reply-To: <39120@nixpkgs.nixlore.dev>
References: <39120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39120#issuecomment-384553005
X-GitHub-Login: ktf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done the requested changes.

@dotlambda I've tried adding `lz4` and `lama`, however they seem not to be picked up when building. I am using an overlay with the following to test:

```
uproot = import ../nixpkgs/pkgs/development/python-modules/uproot {
     inherit (self) lib;
     inherit (super.python27.pkgs) fetchPypi;
     inherit (super.python27.pkgs) buildPythonPackage numpy lz4;
     inherit (super) lzma;
};
```

and I of course added `lz4` and `lzma` to the `propagatedBuildInputs`. Am I doing something trivially wrong?
