From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can't owerride wrapper
Date: Fri, 27 May 2016 09:47:23 +0000
Message-ID: <15743.c222105955@nixpkgs.nixlore.dev>
In-Reply-To: <15743@nixpkgs.nixlore.dev>
References: <15743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15743#issuecomment-222105955
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
packageOverrides = pkgs: rec {
  my_rxvt = foo;
  my_rxvt-with-plugins = let
      rxvt_name = builtins.parseDrvName my_rxvt.name;

    in symlinkJoin {
      name = "${my_rxvt.name}-with-plugins-${my_rxvt.version}";

      paths = [ my_rxvt ] ++ plugins;

      buildInputs = [ makeWrapper ];

      postBuild = ''
        wrapProgram $out/bin/urxvt \
          --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"
        wrapProgram $out/bin/urxvtd \
          --suffix-each URXVT_PERL_LIB ':' "$out/lib/urxvt/perl"
      '';
    };
}
```

Notice `my_rxvt` in various places. Although it should be much more nice to just use patched nixpkgs: `git clone` it, apply the patch and then run `nixos-rebuild switch -I nixpkgs=path/to/nixpkgs`.

Another cleaner solution is to place a patched `wrapper.nix` somewhere and do:

```
packageOverrides = pkgs: rec {
  my_rxvt = foo;
  my_rxvt-with-plugins = pkgs.callPackage ./wrapper.nix {
    rxvt_unicode = my_rxvt;
  };
};
```
