From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perl: method to get the module directory
Date: Mon, 12 Oct 2015 14:14:04 +0000
Message-ID: <10350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10350
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm overriding irssi in order to make the perl package Text::Aspell available to it like this:

```
    irssi = pkgs.stdenv.lib.overrideDerivation pkgs.irssi (oldAttrs: {
      buildInputs = oldAttrs.buildInputs ++ 
                    [ pkgs.aspell
                      pkgs.perlPackages.TextAspell
                      pkgs.makeWrapper 
                    ];
      postInstall = 
        ''
          wrapProgram "$out/bin/irssi" \
            --prefix PERL5LIB : ${pkgs.perlPackages.TextAspell}/lib/perl5/site_perl/5.20.2/x86_64-linux-thread-multi
        '';
    });
```

Having to put `lib/perl5/site_perl/5.20.2/x86_64-linux-thread-multi` feels really horrible, but I couldn't find a way of programmatically getting that path. Have I missed something?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10350
