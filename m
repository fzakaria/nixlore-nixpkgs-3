From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youtube-dl updated too slowly for stable releases
Date: Sat, 16 Jul 2016 20:04:50 +0000
Message-ID: <17020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17020
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a problem which more distributions have, but given the rate of change of the youtube-dl project I see a major mismatch between what Nix wants to offer, which is stability and the inherent instabity of youtube-dl. 

I would like to see youtube-dl built at least everyday (but preferably every release of the upstream project).

One way to solve the larger problem of essentially executing arbitrary code on a machine would be to provide some small VM (docker/don't care) on which the program would be executed (such that there is no data being leaked into the VM environment). 

I don't particularly care about the final solution you might pick in the end (one of them would be to consciously make the choice to not package it anymore).

See below for an example interaction. 

```
nix-env -i youtube-dl &&
~/.nix-profile/bin/youtube-dl 'https://www.youtube.com/watch?v=ZBpkvR2-nQo2H'
```

results in a pile of errors (last one is)

```
AttributeError: 'module' object has no attribute 'sslwrap'
```

Nix 16.03 (Ubuntu 14.04.4 LTS)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17020
