From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build=host=x86 target=arm python
Date: Fri, 30 Nov 2018 20:40:40 +0000
Message-ID: <51295.c443332840@nixpkgs.nixlore.dev>
In-Reply-To: <51295@nixpkgs.nixlore.dev>
References: <51295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51295#issuecomment-443332840
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python is target independent right now. The Python compiler should? be machine independent. So it doesn't really make sense to ask for build=host=x86 target=arm. Instead, I think you just want build=host=target=x86. ```buildPackages``` will give you one more "stage" each time, so this is possible to see for something that is target-specific like gcc. This can let you better understand how the sliding window works:

```
$ nix show-derivation nixpkgs.pkgsCross.armv7l-hf-multiplatform.buildPackages.buildPackages.gcc.cc | jq -r '.. .configureFlags?' | sed 's/ \?--/\n/g' | grep '\(build\|host\|target\)' 
build=x86_64-apple-darwin
host=x86_64-apple-darwin
target=x86_64-apple-darwin
```

```
$ nix show-derivation nixpkgs.pkgsCross.armv7l-hf-multiplatform.buildPackages.gcc.cc | jq -r '.. .configureFlags?' | sed 's/ \?--/\n/g' | grep '\(build\|host\|target\)'
build=x86_64-apple-darwin
host=x86_64-apple-darwin
target=armv7l-unknown-linux-gnueabihf
```

```
$ nix show-derivation nixpkgs.pkgsCross.armv7l-hf-multiplatform.gcc.cc | jq -r '.. .configureFlags?' | sed 's/ \?--/\n/g' | grep '\(build\|host\|target\)'
build=x86_64-apple-darwin
host=armv7l-unknown-linux-gnueabihf
target=armv7l-unknown-linux-gnueabihf
```

targetPackages is only useful in a very small number of cases.
