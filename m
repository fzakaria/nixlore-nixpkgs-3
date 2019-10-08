From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodesPackages.insect: init at 5.4.0
Date: Tue, 08 Oct 2019 08:39:54 +0000
Message-ID: <70652.c539413061@nixpkgs.nixlore.dev>
In-Reply-To: <70652@nixpkgs.nixlore.dev>
References: <70652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70652#issuecomment-539413061
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to make it work imperatively so that's helpful for now.

Even though I added purescript as a buildInput (with https://github.com/NixOS/nixpkgs/pull/67875 so that it matches the requested version) it doesn't seem to detect `purs` (if I run` nix-shell -A nodePackages_10_x.insect ~/nixpkgs`, `$ purs --version` returns 0.13.3 and still tries to phone home
```
✖ Check if a prebuilt 0.13.3 binary is provided for linux
  Error: getaddrinfo ENOTFOUND github.com github.com:443
    at GetAddrInfoReqWrap.onlookup [as oncomplete] (dns.js:56:26)
▬ Download the prebuilt PureScript binary
▬ Verify the prebuilt binary works correctly
▬ Save the downloaded binary to the npm cache directory

npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! purescript@0.13.3 postinstall: `install-purescript --purs-ver=0.13.3`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the purescript@0.13.3 postinstall script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2019-10-08T08_33_54_813Z-debug.log
```
Now if I run nix-build with --option sandbox false, I get another error

```
✔ Download the prebuilt PureScript binary
⠋ Verify the prebuilt binary works correctly
  Save the downloaded binary to the npm cache directory

✖ Verify the prebuilt binary works correctly
  /nix/store/z1qa5bpmx2pm7dbqm1frma4ah857dlrj-node_insect-5.3.0/lib/node_mod…
  Error: spawn /nix/store/z1qa5bpmx2pm7dbqm1frma4ah857dlrj-node_insect-5.3.0/lib
/node_modules/insect/node_modules/purescript/purs.bin ENOENT
    at Process.ChildProcess._handle.onexit (internal/child_process.js:240:19)
    at onErrorNT (internal/child_process.js:415:16)
    at process._tickCallback (internal/process/next_tick.js:63:19)
▬ Save the downloaded binary to the npm cache directory

↓ Fallback: building from source

✖ Check if 'stack' command is available
  stack --allow-different-user --numeric-version
  Error: Command failed with exit code 2 (ENOENT): stack --allow-different-user 
--numeric-version
spawn stack ENOENT
    at Process.ChildProcess._handle.onexit (internal/child_process.js:240:19)
    at onErrorNT (internal/child_process.js:415:16)
    at process._tickCallback (internal/process/next_tick.js:63:19)
▬ Download the PureScript 0.13.3 source
▬ Ensure the appropriate GHC is installed
▬ Build a binary from source
▬ Save the built binary to the npm cache directory

npm ERR! code ELIFECYCLE
npm ERR! errno 1
npm ERR! purescript@0.13.3 postinstall: `install-purescript --purs-ver=0.13.3`
npm ERR! Exit status 1
npm ERR!
npm ERR! Failed at the purescript@0.13.3 postinstall script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /tmp/nix-build-node_insect-5.3.0.drv-24/.npm/_logs/2019-10-08T08_38_55_268Z-debug.log
```
