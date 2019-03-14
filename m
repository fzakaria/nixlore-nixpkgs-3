From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rr: include gdb as a propagated input
Date: Thu, 14 Mar 2019 22:07:27 +0000
Message-ID: <57590.c473084163@nixpkgs.nixlore.dev>
In-Reply-To: <57590@nixpkgs.nixlore.dev>
References: <57590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57590#issuecomment-473084163
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some discussion with other developers on IRC, the `makeWrapper` approach was suggested as superior: notably, `propagatedBuildInputs` results do not appear in `$PATH/bin` e.g. when you use `nix-env` to install packages, for example. A wrapper makes this consistently work in all cases.

---

Here's an example from an expression I updated the other day, which is the Souffle Datalog compiler: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/souffle/default.nix#L41

The basic idea is just to add `makeWrapper` to your `nativeBuildInputs` (this helps cross compilation and ensures it is only available at *build* time, and that `makeWrapper` is not needed at runtime), and then write something like this for a `postInstall` hook:

```
let
  neededToolsPath = stdenv.lib.makeBinPath [ gdb ];
in
  ...
  postInstall = ''
    wrapProgram "$out/bin/rr" --prefix PATH : "${neededToolsPath}"
  '';
```

The use of `makeBinPath` automatically converts the list of packages to a `$PATH`-style semicolon list, and this makes the wrapper more robust to changes over time -- e.g. in case you maybe wanted to add binutils to that path later for some other tool, you only need to add it to the list and be done with it.

You may also use `wrapProgram` at another point in the expression, for example, in a different phase -- but for things like `rr` (or `souffle`), where you can use the default `installPhase` rules, `postInstall` is the most ideal, and will be run after `make install` succeeds.
