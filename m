From: "zopsicle" <zopsicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC has unwanted flags
Date: Fri, 08 Mar 2024 10:53:37 +0000
Message-ID: <18995.c1985479863@nixpkgs.nixlore.dev>
In-Reply-To: <18995@nixpkgs.nixlore.dev>
References: <18995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18995#issuecomment-1985479863
X-GitHub-Login: zopsicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. Then, is there a tool that can provide development environments with Nix packages, for when you’re not building a Nix package? I think "developing software that will exist outside the Nix ecosystem, using tools provided by Nix in an ephemeral environment" is a use case that should be officially supported, and is in fact something a lot of people currently abuse (apparently) nix-shell for.

### Edit (2024-09-21)

I have been using nix-shell without stdenv for almost half a year now and must say that it has been very pleasant. :smiley: The shell environment is precisely as specified in shell.nix, with no surprising magic behavior such as unwanted compiler flags, built-in CMake modules being shadowed, etc. The trick is to use builtins.derivation instead of stdenv.mkDerivation or mkShell for the shell, and set environment variables as desired from the setup script, like this:

```nix
derivation {
    name = "shell";
    builder = "${nixpkgs.coreutils}/bin/false";  # Only for use with nix-shell.
    system = nixpkgs.system;
    stdenv = nixpkgs.writeTextDir "setup" ''
        export PATH=${
            nixpkgs.lib.concatStringsSep ":" [
                "${nixpkgs.cmake}/bin"
                "${nixpkgs.coreutils}/bin"
                "${nixpkgs.gcc}/bin"  # Does not get unwanted flags!
                "${nixpkgs.pkg-config}/bin"
            ]
        }
        export PKG_CONFIG_PATH=${
            nixpkgs.lib.concatStringsSep ":" [
                "${nixpkgs.SDL2.dev}/lib/pkgconfig"
                "${nixpkgs.freetype.dev}/lib/pkgconfig"
            ]
        }
    '';
}
```

Adding a new dependency is a bit more work than "just add it to buildInputs" because you have to set CMake and/or pkg-config environment variables manually. But this is more than made up for by not having to debug problems caused by using stdenv for software development instead of Nixpkgs package authoring.
