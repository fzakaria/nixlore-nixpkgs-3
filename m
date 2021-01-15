From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Fri, 15 Jan 2021 01:05:35 +0000
Message-ID: <83597.c760576389@nixpkgs.nixlore.dev>
In-Reply-To: <83597@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#issuecomment-760576389
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build succeeds on darwin but fails at runtime.
```
make[1]: Entering directory '/private/tmp/nix-build-dgedit-0.10.0.drv-0/dgedit'
make[2]: Entering directory '/private/tmp/nix-build-dgedit-0.10.0.drv-0/dgedit'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-dgedit-0.10.0.drv-0/dgedit'
make[1]: Leaving directory '/private/tmp/nix-build-dgedit-0.10.0.drv-0/dgedit'
qtOwnPathsHook
post-installation fixup
wrapping Qt applications in /nix/store/wazwcnh64pcccnrblz92bn2gk8wqa29i-dgedit-0.10.0/bin /nix/store/wazwcnh64pcccnrblz92bn2gk8wqa29i-dgedit-0.10.0/sbin /nix/store/wazwcnh64pcccnrblz92bn2gk8wqa29i-dgedit-0.10.0/libexec
strip is /nix/store/ynbk6s6nqmrvv17snwydkfn64h81r4yv-cctools-binutils-darwin-949.0.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wazwcnh64pcccnrblz92bn2gk8wqa29i-dgedit-0.10.0/bin 
patching script interpreter paths in /nix/store/wazwcnh64pcccnrblz92bn2gk8wqa29i-dgedit-0.10.0
postPatchMkspecs
postPatchMkspecs
postPatchMkspecs
/nix/store/wazwcnh64pcccnrblz92bn2gk8wqa29i-dgedit-0.10.0
qt.qpa.plugin: Could not find the Qt platform plugin "cocoa" in ""
This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.

[1]    47483 abort      ./result/bin/dgedit
```
Looks like it could be a trivial fix.
