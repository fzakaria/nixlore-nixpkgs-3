From: "robx" <robx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules/protobuf: fix darwin build by using $CXX instead of $CC
Date: Thu, 15 Jun 2017 17:59:03 +0000
Message-ID: <26606.c308820934@nixpkgs.nixlore.dev>
In-Reply-To: <26606@nixpkgs.nixlore.dev>
References: <26606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26606#issuecomment-308820934
X-GitHub-Login: robx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `nix-shell -p nox --run "nox-review wip"`, which failed to what seem to be unrelated reasons:

```
Collecting argparse (from worldengine==0.19.0)
  Could not find a version that satisfies the requirement argparse (from worldengine==0.19.0) (from versions: )
No matching distribution found for argparse (from worldengine==0.19.0)
builder for ‘/nix/store/8nfvw7k46wpfq7gkr4q8ng6szwr60a31-python2.7-worldengine-0.19.0.drv’ failed with exit code 1
error: build of ‘/nix/store/8nfvw7k46wpfq7gkr4q8ng6szwr60a31-python2.7-worldengine-0.19.0.drv’ failed
The invocation of "nix-build -A python36Packages.gmusicapi -A python27Packages.python-axolotl -A python27Packages.tensorflowWithoutCuda -A python27Packages.protobuf2_6 -A python27Packages.edward -A python36Packages.protobuf3_0 -A python27Packages.protobuf3_0 -A python36Packages.worldengine -A python27Packages.protobuf3_2 -A python27Packages.gmusicapi -A electrum-ltc -A python27Packages.protobuf -A python36Packages.python-axolotl -A python27Packages.tensorflow -A python27Packages.tflearn -A python27Packages.gplaycli -A python36Packages.protobuf3_2 -A python27Packages.worldengine -A python27Packages.ddar /s/nixpkgs" failed
```
