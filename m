From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchdarcs: Host resolving seems to fail in some cases
Date: Sun, 07 Feb 2016 20:34:33 +0000
Message-ID: <12868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12868
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

e.g. for screen-message (https://github.com/NixOS/nixpkgs/commit/6265123f7a687143a9ee20888cae5e07fb08c087) the following error occurs on hydra:

```
building path(s) ‘/nix/store/d2rwy7n9zjhhd3195qwx95ymxdci4dyr-fetchdarcs’
getting http://darcs.nomeata.de/screen-message.debian  (tag 0.23-1)  into /nix/store/d2rwy7n9zjhhd3195qwx95ymxdci4dyr-fetchdarcs

darcs failed:  Not a repository: http://darcs.nomeata.de/screen-message.debian (CouldNotResolveHost)

HINT: Do you have the right URI for the repository?

builder for ‘/nix/store/06ls4az5kyhrh2g95gs2rbbimfg40c9g-fetchdarcs.drv’ failed with exit code 2
```

A local build fetches the source just fine.

cc @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12868
