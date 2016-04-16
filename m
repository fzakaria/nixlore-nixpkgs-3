From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel hacking on NixOS?
Date: Sat, 16 Apr 2016 08:57:56 +0000
Message-ID: <14721.c210776434@nixpkgs.nixlore.dev>
In-Reply-To: <14721@nixpkgs.nixlore.dev>
References: <14721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14721#issuecomment-210776434
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is what I have so far:

```
$ nix-shell -A linuxPackages.kernel
$ unpackPhase
$ cd linux-4.4.6/
$ echo $configurePhase
runHook preConfigure ln -sv /nix/store/6gg85hq4ccd2s1r9y6iyk61vblya8mw3-linux-config-4.4.6 $buildRoot/.config make $makeFlags "${makeFlagsArray[@]}" oldconfig runHook postConfigure # Note: we can get rid of this once http://permalink.gmane.org/gmane.linux.kbuild.devel/13800 is merged. buildFlagsArray+=("KBUILD_BUILD_TIMESTAMP=$(date -u -d @$SOURCE_DATE_EPOCH)")
$ exec $configurePhase
bash: exec: runHook: not found
```
