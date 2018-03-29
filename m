From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nix-env_-qas_fails_with_"error:_attribute_=E2=80=98glibc?= =?utf-8?q?=E2=80=99_missing"?=
Date: Thu, 29 Mar 2018 09:24:59 +0000
Message-ID: <36848.c377177301@nixpkgs.nixlore.dev>
In-Reply-To: <36848@nixpkgs.nixlore.dev>
References: <36848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36848#issuecomment-377177301
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be in either ```~/.nixpkgs/config.nix``` or ```~/.config/nixpkgs/config.nix```. If both don't exist, then you haven't messed with it. Can you verify really quick that this still gives you the issue:

```
nix-env -qas --arg config '{allowUnfree = false; allowBroken = false;}' -f https://github.com/NixOS/nixpkgs/archive/7a04c2ca296c0698f1c7d5c17be7f931f77691f7.tar.gz --show-trace
```

On my machine this gives no errors.
