From: "roconnor" <roconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bash vulnerable to CVE-2014-7186
Date: Sun, 28 Sep 2014 02:50:09 +0000
Message-ID: <4299.c57073011@nixpkgs.nixlore.dev>
In-Reply-To: <4299@nixpkgs.nixlore.dev>
References: <4299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4299#issuecomment-57073011
X-GitHub-Login: roconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've applied Florian's unofficial patch and my current configuration.nix contains the following:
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
          url = "https://gist.githubusercontent.com/kruton/33a4a9ed876499a7d68a/raw/e7b9c3d5174ce57584a5819b0f3808d9a6e3b8b9/bash-shellshock-fix.patch";
          sha256 = "1asgwq9pdv00a461x174pg894jy38x27b41b78hbm3xvdc18vnwp";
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
          url = "https://gist.githubusercontent.com/kruton/33a4a9ed876499a7d68a/raw/e7b9c3d5174ce57584a5819b0f3808d9a6e3b8b9/bash-shellshock-fix.patch";
          sha256 = "1asgwq9pdv00a461x174pg894jy38x27b41b78hbm3xvdc18vnwp";
        })
      ];
    });
  }
];
```
And results in:
```
$ bash /nix/store/dji190m4vshspa7afckm3wm3advk2hk5-bashcheck
Not vulnerable to CVE-2014-6271 (original shellshock)
Not vulnerable to CVE-2014-7169 (taviso bug)
/nix/store/dji190m4vshspa7afckm3wm3advk2hk5-bashcheck: line 18: 22588 Segmentation fault      bash -c "true $(printf '<<EOF %.0s' {1..79})" 2> /dev/null
Vulnerable to CVE-2014-7186 (redir_stack bug)
Test for CVE-2014-7187 not reliable without address sanitizer
Variable function parser inactive, likely safe from unknown parser bugs
```
