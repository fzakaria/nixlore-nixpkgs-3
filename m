From: "foosinn" <foosinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SUID wrappers (i.e. `sudo`) do not work in FHSEnvs
Date: Thu, 10 Jun 2021 11:36:46 +0000
Message-ID: <69338.c858546433@nixpkgs.nixlore.dev>
In-Reply-To: <69338@nixpkgs.nixlore.dev>
References: <69338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69338#issuecomment-858546433
X-GitHub-Login: foosinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also run into this. 2-liner to reproduce:
```bash
nix-shell -E '{pkgs ? import <nixpkgs> {} }: (pkgs.buildFHSUserEnv { name = "test"; targetPkgs = pkgs: (with pkgs; [ sudo ]);}).env'
sudo whoami
```
