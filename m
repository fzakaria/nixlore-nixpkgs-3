From: "johbo" <johbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs package should build with Cocoa on OSX
Date: Sat, 22 Aug 2015 18:20:12 +0000
Message-ID: <9292.c133736872@nixpkgs.nixlore.dev>
In-Reply-To: <9292@nixpkgs.nixlore.dev>
References: <9292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9292#issuecomment-133736872
X-GitHub-Login: johbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I already created an override for this for my macbook, maybe that's a good point to start:

``` nix
{
    emacs = pkgs.lib.overrideDerivation pkgs.emacs (oldAttrs: {
      # Adding support for the GUI integration for darwin
      configureFlags = oldAttrs.configureFlags ++ pkgs.lib.optional pkgs.stdenv.isDarwin [
        "--with-ns --disable-ns-self-contained"
      ];

      # Copy over the generated Emacs.app data
      postInstall = oldAttrs.postInstall + pkgs.lib.optionalString pkgs.stdenv.isDarwin ''
        mkdir -p $out/Applications
        cp -r nextstep/Emacs.app $out/Applications
      '';

    });
}
```

I am using currently a symlink to get emacs also into the applications inside of the launcher:

```
$ ls -l ~/Applications/
total 4
lrwxr-xr-x 1 johannes staff 51 May  1 19:20 Emacs.app -> /Users/johannes/.nix-profile/Applications/Emacs.app
```

Works quite ok for me, maybe it's time to throw this into a small PR.
