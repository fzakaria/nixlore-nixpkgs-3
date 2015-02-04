From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] new package: Mendeley
Date: Wed, 04 Feb 2015 06:06:10 +0000
Message-ID: <5940.c72795907@nixpkgs.nixlore.dev>
In-Reply-To: <5940@nixpkgs.nixlore.dev>
References: <5940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5940#issuecomment-72795907
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -f . -qa '*' --meta --xml --drv-path --show-trace
error: while querying the derivation named ‘mendeley-1.13.1-stable_amd64’:
while evaluating the attribute ‘installPhase’ of the derivation ‘mendeley-1.13.1-stable_amd64’ at "/home/bfo/nixpkgs/pkgs/applications/office/mendeley/default.nix":34:3:
while evaluating ‘makeSearchPath’ at "/home/bfo/nixpkgs/lib/strings.nix":44:28, called from "/home/bfo/nixpkgs/pkgs/applications/office/mendeley/default.nix":52:20:
while evaluating ‘concatStringsSep’ at "/home/bfo/nixpkgs/lib/strings.nix":34:33, called from "/home/bfo/nixpkgs/lib/strings.nix":45:5:
while evaluating ‘fold’ at "/home/bfo/nixpkgs/lib/lists.nix":20:19, called from "/home/bfo/nixpkgs/lib/strings.nix":35:5:
while evaluating ‘fold'’ at "/home/bfo/nixpkgs/lib/lists.nix":23:15, called from "/home/bfo/nixpkgs/lib/lists.nix":27:8:
while evaluating anonymous function at "/home/bfo/nixpkgs/lib/strings.nix":15:32, called from "/home/bfo/nixpkgs/lib/lists.nix":26:14:
while evaluating anonymous function at "/home/bfo/nixpkgs/lib/strings.nix":45:32, called from undefined position:
attribute ‘gcc’ missing, at "/home/bfo/nixpkgs/pkgs/applications/office/mendeley/default.nix":25:5
```

gcc -> cc?
