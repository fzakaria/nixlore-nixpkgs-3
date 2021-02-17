From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for darwin to jetbrains jdk
Date: Wed, 17 Feb 2021 00:09:20 +0000
Message-ID: <84263.c780199691@nixpkgs.nixlore.dev>
In-Reply-To: <84263@nixpkgs.nixlore.dev>
References: <84263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84263#issuecomment-780199691
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For most packages there are only a few differences between the darwin build and the linux build. In these case, `lib.optionals stdenv.isDarwin` is used to add additional buildInputs only for the darwin build.

I haven't seen many packages where the darwin build is entirely different, but specifically for jetbrain this will probably be the case. Of course the best solution would be to fix the source-built Jetbrains.jdk on darwin, but I don't have a Mac and I don't have the motivation to put this much time into support for a proprietary operating system that's against my core values in a lot of cases and that I don't use.

So in this case someone(tm) should probably revive the old prebuilt jetbrains.jdk packaging just for darwin (or use the expression from the first post of this issue). The `if stdenv.isDarwin then ... else ...` pattern could be used in `pkgs/top-level/all-packages.nix` to point `jetbrains.jdk` to a different derivation, something like this:

```

  jetbrains = (recurseIntoAttrs (callPackages ../applications/editors/jetbrains {
    [...]
    jdk = jetbrains.jdk;
  }) // {
    jdk-sourcebuilt = callPackage ../development/compilers/jetbrains-jdk {  };
    jdk-prebuilt = callPackage ../development/compilers/jetbrains-jdk/prebuilt.nix {  };
    jdk = if stdenv.isDarwin then jetbrains.jdk-prebuilt else jetbrains.jdk-sourcebuilt;
  });

```

I don't think naming the file `darwin.nix` would make a lot of sense in this case, because the prebuilt packaging will look a lot like it would on Linux, and it could even support Linux in addition to the source-built jdk.
