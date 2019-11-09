From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox and Linux Kernel can't compile with ccache
Date: Sat, 09 Nov 2019 05:32:56 +0000
Message-ID: <73029.c552068530@nixpkgs.nixlore.dev>
In-Reply-To: <73029@nixpkgs.nixlore.dev>
References: <73029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73029#issuecomment-552068530
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that, virtualbox use `stdenv_32bit` to compile, but in the `ccache` module the package is overridden by the default `ccacheStdenv`.
The issue can be fixed by manually change the stdenv:
```nix
  nixpkgs.overlays = [
    (self: super: {
      virtualbox = super.virtualbox.override {
        stdenv = with self; overrideCC stdenv_32bit (ccacheWrapper.override { cc = stdenv_32bit.cc; });
      };
    })
  ];
```
But I think this is too hacky because I need to manually inspect the actual `stdenv` used by each package. I tried to patch the `programs.ccache` module like this:
```nix
    # target configuration
    (mkIf (cfg.packageNames != []) {
      nixpkgs.overlays = [
        (self: super: genAttrs cfg.packageNames (pn: super.${pn}.override {
          stdenv = builtins.trace "with ccache: ${pn}" (self.overrideCC super.${pn}.stdenv self.ccacheWrapper.overrde { cc = super.${pn}.stdenv.cc; } );
        }))
      ...
      ];
    })
```
but this will not work because `super.${pn}.stdenv` is not overrideable. Do you have any suggestions?
