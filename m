From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm-packages: get rid of extra build depedencies for manpages
Date: Thu, 13 Jul 2017 09:14:37 +0000
Message-ID: <26818.c315020922@nixpkgs.nixlore.dev>
In-Reply-To: <26818@nixpkgs.nixlore.dev>
References: <26818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26818#issuecomment-315020922
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks the NixOS channel update:
```
Jul 13 08:31:26 webserver update-nixos-unstable-start[7036]: error: path ‘/nix/store/042yklr7p47rqcq56yr5s6qh0xslhlbp-llvm-4.0.1-man’ is not valid
Jul 13 08:31:26 webserver update-nixos-unstable-start[7036]: Died at /nix/store/rliwwbr2nnszan9nxp76lmx7js3kriq8-nixos-channel-scripts/bin/.mirror-nixos-branch-wrapped line 159.
```

The reason is that this line:
```
drv // { man = drv-manpages.man; outputs = drv.outputs ++ ["man"]; };
```
makes Hydra think that the `llvm` derivation has a `man` output, but it doesn't. See http://hydra.nixos.org/build/56151666#tabs-details, which has `/nix/store/042yklr7p47rqcq56yr5s6qh0xslhlbp-llvm-4.0.1-man` as an output. However, that path never gets built because it's not actually an output of the `.drv`.

A possible fix is to have `hydra-eval-jobs` looks at the `.drv` instead of the outputs of the evaluated derivation attrset.
