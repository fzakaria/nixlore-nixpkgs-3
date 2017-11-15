From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] [wip] kernel: attempt to rerun unpackPhase if sthg fishy (e.g. buildRoot unset)
Date: Wed, 15 Nov 2017 11:12:16 +0000
Message-ID: <31463.c344561604@nixpkgs.nixlore.dev>
In-Reply-To: <31463@nixpkgs.nixlore.dev>
References: <31463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31463#issuecomment-344561604
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I got some more understanding of the problem also thanks to clever, i.e., even if your `src` is local, it will be fetched to the store (which explains why nix-repl> mptcp-local.src prints a path to the store, which surprised me at first). The special bit compared to other software is that one derviation inherits the kernel source, aka the config derivation in generic.nix with
` inherit (kernel) src patches preUnpack;`
Thus any change I would make to the src would trigger a config regeneration (aka a copy of the file/patchingPhase/make config). So it's better to leave the upstream source because the config is generated only once and can be used after in the nix-shell.
(then I had wrong include path for seemingly no reason until I ran mrproper).

Now it compiles but I notice it compiles a lot of things. I intend to build a minimal image for qemu testing purpose. How can I prevent  config generation and use my own, there seems to be the config 
```
# Manually specified nixexpr representing the config
  # If unspecified, this will be autodetected from the .config
  config ? stdenv.lib.optionalAttrs allowImportFromDerivation (readConfig configfile),
```

Back to the initial issue, it might be best during the configPhase to not assume any specific folder and ask the user instead where he wants to build, sthg like
```
 if [ -z "$buildRoot" ]; then

          # assume we are in the $sourceRoot folder
          echo "buildRoot is not set, please set it to the folder where you want to build"
          exit
 else
  mkdir $buildRoot/build
...

```
