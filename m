From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl patch shebangs strange behavior
Date: Sat, 15 Feb 2020 00:55:16 +0000
Message-ID: <80152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80152
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm attempting to package [latexml](https://github.com/brucemiller/LaTeXML) which is a perl package. I used `nix-generate-from-cpan` and after a little tuning got this in `perl-packages.nix`:

```nix
  LaTeXML = buildPerlPackage {
    pname = "LaTeXML";
    version = "0.8.4";
    src = fetchurl {
      url = "mirror://cpan/authors/id/B/BR/BRMILLER/LaTeXML-0.8.4.tar.gz";
      sha256 = "92599b45fb587ac14b2ba9cc84b85d9ddc2deaf1cbdc2e89e7a6559e1fbb34cc";
    };
    propagatedBuildInputs = [ ArchiveZip DBFile FileWhich IOString ImageSize JSONXS LWP ParseRecDescent TextUnidecode URI XMLLibXML XMLLibXSLT ];
    # tests fail
    doCheck = false;
    meta = {
      description = "Transforms TeX and LaTeX into XML/HTML/MathML";
      license = stdenv.lib.licenses.free;
    };
  };
```

Strangely, the resulting executables have very long shebangs in the form
```
#!/nix/store/mj2g3fk1wdixjs5v34r9wzfn97g4hhxn-coreutils-8.31/bin/env perl -I/nix/store/z56j6ssk75r4qqf3i2yv8g0ai8nip6gp-perl-5.30.1/lib/perl5/site_perl -I/nix/store/....
```
Total of like 16k characters. When I attempt to run them I get something like:
```
> ./result/bin/latexmlc ~/practice/latex/scratch.tex --dest page.html
/nix/store/mj2g3fk1wdixjs5v34r9wzfn97g4hhxn-coreutils-8.31/bin/env: ‘perl -I/nix/store/z56j6ssk75r4qqf3i2yv8g0ai8nip6gp-perl-5.30.1/lib/perl5/site
_perl -I/nix/store/79vlp93j3bm7p2hr1m1wj3wrya9b788k-perl5.30.1-Archive-Zip-1.67/lib/perl5/site_perl -I/nix/st’: No such file or directory
/nix/store/mj2g3fk1wdixjs5v34r9wzfn97g4hhxn-coreutils-8.31/bin/env: use -[v]S to pass options in shebang lines
```
The original executables have reasonable shebangs: `#!/usr/bin/env perl`. Why does nixpkgs generate this shebang? Is there a way to avoid it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80152
