From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Update tribler
Date: Sun, 28 Dec 2014 16:47:25 +0000
Message-ID: <5418.c68212235@nixpkgs.nixlore.dev>
In-Reply-To: <5418@nixpkgs.nixlore.dev>
References: <5418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5418#issuecomment-68212235
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we usually don't pass `pythonPackages` into a package expression. The usual way is to use

```
foo = callPackage ./foo {
  inherit (pythonPackages) pyfoo pybar;
};
```

in `all-packages.nix`.
If you insist on using pythonPackages _inside_ your expression, consider using

```
  pythonPath = with pythonPackages; [ pyfoo pybar ];
```

same goes for `buildInputs` and every other place you use `pythonPackages.foo`
