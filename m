From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Sun, 28 Sep 2014 14:16:59 +0000
Message-ID: <4299.c57086797@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57086797
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mirror://gnu/bash/bash-4.2-patches/bash42-050 appears to be an official fix now.

I'm running

```
system.replaceRuntimeDependencies = with pkgs; [
  {
    original = bash;
    replacement = pkgs.lib.overrideDerivation bash (oldAttrs: {
      patches = oldAttrs.patches ++ [
        (fetchurl {
          url = "mirror://gnu/bash/bash-4.2-patches/bash42-048";
          sha256 = "091xk1ms7ycnczsl3fx461gjhj69j6ycnfijlymwj6mj60ims6km";
        })
        (fetchurl {
          url = "mirror://gnu/bash/bash-4.2-patches/bash42-049";
          sha256 = "1d2ympd8icz3q3kbsf2d8inzqpv42q1yg12kynf316msiwxdca3z";
        })
        (fetchurl {
          url = "mirror://gnu/bash/bash-4.2-patches/bash42-050";
          sha256 = "19lb9nh0x5siwf21xkga3khy5pa3srfrlx97mby4cfz8am2bh68s";
        })
      ];
    });
  }
  {
    original = bashInteractive;
    replacement = pkgs.lib.overrideDerivation bashInteractive (oldAttrs: {
      patches = oldAttrs.patches ++ [
        (fetchurl {
          url = "mirror://gnu/bash/bash-4.2-patches/bash42-048";
          sha256 = "091xk1ms7ycnczsl3fx461gjhj69j6ycnfijlymwj6mj60ims6km";
        })
        (fetchurl {
          url = "mirror://gnu/bash/bash-4.2-patches/bash42-049";
          sha256 = "1d2ympd8icz3q3kbsf2d8inzqpv42q1yg12kynf316msiwxdca3z";
        })
        (fetchurl {
          url = "mirror://gnu/bash/bash-4.2-patches/bash42-050";
          sha256 = "19lb9nh0x5siwf21xkga3khy5pa3srfrlx97mby4cfz8am2bh68s";
        })
      ];
    });
  }
];
```
