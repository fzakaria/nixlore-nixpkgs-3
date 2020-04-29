From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building emacs-packages-deps fails: subdirs.el is missing
Date: Wed, 29 Apr 2020 20:39:10 +0000
Message-ID: <66706.c621450796@nixpkgs.nixlore.dev>
In-Reply-To: <66706@nixpkgs.nixlore.dev>
References: <66706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66706#issuecomment-621450796
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into a similar issue while trying to set `programs.emacs.package` to a derivation built `emacsWithPackages`. Adapting @rossabaker 's workaround, I ended up with something analogous to

``` nix
{
  programs.emacs.package = emacsP.overrideAttrs (oldAttrs: {
    buildCommand = oldAttrs.buildCommand + ''
      ln -s $emacs/share/emacs $out/share/emacs
    '';
  });
}
```

This is working for me so far.
