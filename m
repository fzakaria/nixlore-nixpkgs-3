From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-vm: fix script syntax and VM args
Date: Sun, 16 Sep 2018 19:46:40 +0000
Message-ID: <34409.c421820911@nixpkgs.nixlore.dev>
In-Reply-To: <34409@nixpkgs.nixlore.dev>
References: <34409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34409#issuecomment-421820911
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have outlined the changes required for 18.03 which make it work for me here: https://github.com/steveeJ/nixpkgs-channels/pull/1

I'm building this with the following script:

```sh
#!/usr/bin/env bash
set -x
rm $(hostname).qcow2
set -e

nix-build -K --show-trace ${HOME}/src/github/NixOS/nixpkgs-channels/nixos \
    -I nixos-config=${HOME}/src/steveej/nix-expressions/nixos-configuration/steveej-laptop/configuration.nix \
    -A vmWithBootLoader

./result/bin/run-*-vm 
```

I will try to reproduce this on master too and update this PR
