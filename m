From: "jeff-hykin" <jeff-hykin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option to disable binary cache
Date: Sat, 04 Feb 2023 16:27:00 +0000
Message-ID: <20542.c1416794027@nixpkgs.nixlore.dev>
In-Reply-To: <20542@nixpkgs.nixlore.dev>
References: <20542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20542#issuecomment-1416794027
X-GitHub-Login: jeff-hykin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is still an issue on nix 2.12. Rather than gentoo-esk reasons I need it for trying to understand how nixpkgs works (order of evaluation) and estimating build times.

```sh
nix \
    --extra-experimental-features 'nix-command flakes' \
    build \
    -vvvvv \
    --option build-use-substitutes false \
    --option substitute false \
    --substituters '' \
    '.#cowsay'


evaluating derivation 'git+file:///Users/jeffhykin/repos/nixpkgs-skeleton#cowsay'...
resolved HEAD ref 'refs/heads/master' for repo '/Users/jeffhykin/repos/nixpkgs-skeleton'
using revision 4fa7caa4a20fa392451267f711b7104fb083c36e of repo '/Users/jeffhykin/repos/nixpkgs-skeleton'
acquiring write lock on '/nix/var/nix/temproots/1089'
using cache entry '{"name":"source","rev":"4fa7caa4a20fa392451267f711b7104fb083c36e","type":"git"}' -> '{"lastModified":1674427778,"rev":"4fa7caa4a20fa392451267f711b7104fb083c36e","revCount":2}', '/nix/store/bykjr6l0p8if3n1b5ysmhg213f2cznxz-source'
got tree '/nix/store/bykjr6l0p8if3n1b5ysmhg213f2cznxz-source' from 'git+file:///Users/jeffhykin/repos/nixpkgs-skeleton?ref=refs%2fheads%2fmaster&rev=4fa7caa4a20fa392451267f711b7104fb083c36e'
checking access to '/nix/store/bykjr6l0p8if3n1b5ysmhg213f2cznxz-source/flake.nix'
evaluating file '/nix/store/bykjr6l0p8if3n1b5ysmhg213f2cznxz-source/flake.nix'
old lock file: {
  "nodes": {
    "root": {}
  },
  "root": "root",
  "version": 7
}
computing lock file node ''
new lock file: {
  "nodes": {
    "root": {}
  },
  "root": "root",
  "version": 7
}
trying flake output attribute 'packages.aarch64-darwin.cowsay'
using cached attrset attribute ''
trying flake output attribute 'legacyPackages.aarch64-darwin.cowsay'
using cached string attribute 'legacyPackages.aarch64-darwin.cowsay.type'
using cached string attribute 'legacyPackages.aarch64-darwin.cowsay.drvPath'
using cached list of strings attribute 'legacyPackages.aarch64-darwin.cowsay.meta.outputsToInstall'
querying info about missing paths...
starting pool of 24 threads
building of '/nix/store/54arbcss46kicrgqxfd0xbllb5dmn6zs-cowsay-3.7.0.drv!man,out' from .drv file: created
building of '/nix/store/54arbcss46kicrgqxfd0xbllb5dmn6zs-cowsay-3.7.0.drv!man,out' from .drv file: woken up
querying info about missing paths...
starting pool of 24 threads
entered goal loop
building of '/nix/store/54arbcss46kicrgqxfd0xbllb5dmn6zs-cowsay-3.7.0.drv!man,out' from .drv file: init
building of '/nix/store/54arbcss46kicrgqxfd0xbllb5dmn6zs-cowsay-3.7.0.drv!man,out' from .drv file: loading derivation
building of '/nix/store/54arbcss46kicrgqxfd0xbllb5dmn6zs-cowsay-3.7.0.drv!man,out' from .drv file: have derivation
building of '/nix/store/54arbcss46kicrgqxfd0xbllb5dmn6zs-cowsay-3.7.0.drv!man,out' from .drv file: done
building of '/nix/store/54arbcss46kicrgqxfd0xbllb5dmn6zs-cowsay-3.7.0.drv!man,out' from .drv file: goal destroyed

nixpkgs-skeleton on  master [$?] 
```
