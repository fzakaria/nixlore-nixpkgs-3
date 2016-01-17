From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xorg package set does not allow proper overriding of its elements
Date: Sun, 17 Jan 2016 11:21:48 +0000
Message-ID: <11944.c172315076@nixpkgs.nixlore.dev>
In-Reply-To: <11944@nixpkgs.nixlore.dev>
References: <11944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11944#issuecomment-172315076
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@exi, all packages that are created with `callPackage` or `makeOverridable` support overriding; there is nothing package else sets would have to do to support that. The code you quoted from the Haskell package set makes overriding easier, yes, but that's all it does. For example, the following `~/.nixpkgs/config.nix` snippet replaces `xorg.xmessage` with a version that says "Hello, world" at build time and then exits:
```
{
  packageOverrides = super: let self = super.pkgs; in {
    xorg = super.xorg // {
      xmessage = self.lib.overrideDerivation super.xorg.xmessage (drv: {
        configurePhase = "echo Hello, world; exit 1";
      });
    };
  };
}
```
Now, it's build like this:
```
$ nix-build --no-out-link "<nixpkgs>" -A xorg.xmessage
these derivations will be built:
  /nix/store/0bq2q37cf5bflfx9hj5d8gwy3j2i4m1v-xmessage-1.0.4.drv
building path(s) ‘/nix/store/zscpm6d46wslkp9ff868dxkd1260b12n-xmessage-1.0.4’
unpacking sources
unpacking source archive /nix/store/g18b5g7r7y4rkc6hwbf87ayqjf7lwccp-xmessage-1.0.4.tar.bz2
source root is xmessage-1.0.4
patching sources
configuring
Hello, world
builder for ‘/nix/store/0bq2q37cf5bflfx9hj5d8gwy3j2i4m1v-xmessage-1.0.4.drv’ failed with exit code 1
```
