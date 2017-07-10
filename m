From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell library builds via cabal but not via nix
Date: Mon, 10 Jul 2017 17:17:52 +0000
Message-ID: <27170.c314173953@nixpkgs.nixlore.dev>
In-Reply-To: <27170@nixpkgs.nixlore.dev>
References: <27170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27170#issuecomment-314173953
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm pretty sure you were right to be editing your `default.nix`. That `mkDerivation` call describes both how to compile this package and what environment it needs to run in.

Note that the whole file is a big function declaration and the variable names you can use are all pattern matched out of a dictionary/record at the beginning. For example, before it can declare that `license = stdenv.lib.licenses.bsd3`, it had to extract `stdenv` from the argument dictionary, which it does on line 4.

That's why on your first attempt you got the message:

```
error: undefined variable ‘pkgs’
```

Because you used something from inside the `pkgs` dictionary without telling nix where that came from.
