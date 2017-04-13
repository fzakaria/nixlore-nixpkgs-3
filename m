From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using vim.ftNix = false in ~/.nixpkgs/config.nix makes vim inaccessible.
Date: Thu, 13 Apr 2017 18:50:59 +0000
Message-ID: <24852.c293989791@nixpkgs.nixlore.dev>
In-Reply-To: <24852@nixpkgs.nixlore.dev>
References: <24852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24852#issuecomment-293989791
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I'm understanding this correctly, vim.ftNix should be a top-level config option in your config.nix, which, AFAICT, doesn't break anything.  (It only appears to modify the build of qvim, which I'm not using, so I'm not sure it works.)

If you set vim.ftNix = false in packageOverrides in config.nix, then it would break, since you're now overriding the "vim" package, which is supposed to be a derivation, with the nearly empty set { ftNix = false}; nix-env will then correctly ignore this non-package.

To be a bit more clear:
```nix
{
  vim.ftNix = true; # Should enable the flag in qvim
  packageOverrides = pkgs: rec {
    # vim.ftNix = true; # Would hide the actual vim package if enabled
    # vim = { ftNix = true; }; # Equivalent to the line above
    vim = pkgs.vim.overridePackage {
      # The usual way to override packages, since this will start with the base vim package and apply your changes
    };
  };
}
```

I know I've been confused about what goes where in config.vim, so I'm guessing this is your issue.  If it isn't, it might be good if you could provide more detail (e.g., a full config.nix that reproduces the problem).
