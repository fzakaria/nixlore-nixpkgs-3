From: "spy-tech" <spy-tech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: realpath called with unchecked arguments nullifies Docker image building support on NixOS
Date: Mon, 12 Dec 2016 15:06:11 +0000
Message-ID: <21100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21100
X-GitHub-Login: spy-tech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following applies to both 16.09 and master:

realpath can be called with a missing argument like can be observed in the following output: 

```
Unpacking base image...
realpath: missing operand
Try 'realpath --help' for more information.
realpath: missing operand
Try 'realpath --help' for more information.
realpath: missing operand
Try 'realpath --help' for more information.
realpath: missing operand
Try 'realpath --help' for more information.
```

The location of the call is here. 

```
# build-support/docker/default.nix
421:          for f in $(tar -tf $1 | xargs realpath -ms --relative-to=.); do
```

I'd say the basic problem is that the above code is written in an *extremely* fragile way. The reference to $1 is incorrect, looping in this particular way is also wrong in general, assuming the set of files that is being generated is probably also wrong in general. There is just so much wrong with it, that it's hard to list all of it. 

This breaks docker support on NixOS completely and as such is a blocker.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21100
