From: "lierdakil" <lierdakil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix on gentoo: uim and gtk+
Date: Sun, 17 Dec 2017 16:33:42 +0000
Message-ID: <32491.c352267967@nixpkgs.nixlore.dev>
In-Reply-To: <32491@nixpkgs.nixlore.dev>
References: <32491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32491#issuecomment-352267967
X-GitHub-Login: lierdakil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately I was able to achieve the behavior I wanted by using `xim` as the input method and uim's xim bridge, but this is obviously a rather indirect way of going about it. 

A more straightforward solution would be to run something similar to [this](https://github.com/NixOS/nixpkgs/blob/4fb4d2f407878b0e49161df001e022ea52307ab3/nixos/modules/i18n/input-method/default.nix#L14) whenever uim is updated, but I couldn't figure a way to do that, at least not without root permissions.

It's entirely possible I'm missing something obvious, since I'm just not familiar enough with Nix. FWIW, I'm managing nix packages via a custom environment, which looks something like this in my `config.nix`:
```nix
{
  packageOverrides = pkgs: with pkgs; {
    /* some overrides... */
    myPackages = buildEnv {
      name = "my-packages";
      paths = [
        uim
        /* other packages ... */
      ];
    };
  };
}
```
If there's some way to run a command that writes to `/nix/store/...-my-packages/etc` after the environment is more or less built, please let me know.
