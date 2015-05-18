From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Mon, 18 May 2015 17:30:37 +0000
Message-ID: <7835.c103142770@nixpkgs.nixlore.dev>
In-Reply-To: <7835@nixpkgs.nixlore.dev>
References: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835#issuecomment-103142770
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you wrap all option definitions under the config attribute?

```
{ config, pkgs, lib, hydra_path ? "/some/path/hydra", ... }:

{
  imports = [
    ...
    "${hydra_path}/hydra-module.nix"
  ];
  importsArgs = [ "hydra_path" ];
  config = {
    …
  };
}
```
