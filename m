From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get Nix to be a supported language on travis-ci
Date: Fri, 27 May 2016 11:52:13 +0000
Message-ID: <15749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15749
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need 3 people to be official supported for community-supported Nix at travis-ci. This way we could use their docker container infrastructure, which is way superior of the old VM based. I'm volunteering to be one of the 3.

After we have 2 more Nix developers, we have to go through https://docs.travis-ci.com/user/languages/community-supported-languages/ to get it upstream.
#### Current situation

If one wants to be able to use `nix` in a project, you have to use sudo to install Nix first. For example:
https://github.com/domenkozar/hydra-frontend/blob/master/.travis.yml
#### After Nix being first-class citizen in travis-ci

The `.travis.yml` file would be:

```
language: nix
script: ./bin/runtests
```

That's it. Nix integration would provide an image with installed package manager and run `nix-build` in install phase.

cc @copumpkin for updated before/after section

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15749
