From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of Zen-kernel
Date: Tue, 14 Jul 2020 00:13:22 +0000
Message-ID: <74834.c657893320@nixpkgs.nixlore.dev>
In-Reply-To: <74834@nixpkgs.nixlore.dev>
References: <74834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74834#issuecomment-657893320
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've noticed a significant improvement in responsiveness overall. That's hard to see on a performance test, but Linux always felt laggy to me in a way that Windows doesn't... I was able to do a blind test to confirm that the Zen kernel at least improves on that, IMO significantly.

(It's not double blind when the other party is a computer, right?)

For the time being, I'm using this to run it:
```
  boot.kernelPackages = let
    linux_zen_pkg = { fetchurl, buildLinux, ... } @ args:
    buildLinux (args // rec {
        version = "5.7.8-zen2";
        modDirVersion = version;
  
        src = builtins.fetchGit {
          url = https://github.com/zen-kernel/zen-kernel.git;
          ref = "refs/tags/v${version}";
        };

        kernelPatches = [];

        extraMeta.branch = "5.7";
      } // (args.argsOverride or {}));
    linux_zen = pkgs.callPackage linux_zen_pkg {};
  in 
    pkgs.recurseIntoAttrs (pkgs.linuxPackagesFor linux_zen);
```
