From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] p4v: init at 2017.3.1601999
Date: Sun, 18 Mar 2018 18:40:15 +0000
Message-ID: <36884.c374030680@nixpkgs.nixlore.dev>
In-Reply-To: <36884@nixpkgs.nixlore.dev>
References: <36884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36884#issuecomment-374030680
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
grahamc@Morbo> HOME=/homeless-shelter NIX_PATH=nixpkgs=$(pwd) nix-instantiate ./default.nix -A p4v --option restrict-eval true --option build-timeout 1800 --argstr system x86_64-darwin --show-trace                   
error: while evaluating the attribute ‘handled’ at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:206:7:
while evaluating ‘handleEvalIssue’ at /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:124:28, called from /home/grahamc/projects/nixpkgs/pkgs/stdenv/generic/check-meta.nix:207:14:
Package ‘p4v-2017.3.1601999’ in /home/grahamc/projects/nixpkgs/pkgs/applications/version-management/p4v/default.nix:42 has an unfree license (‘unfreeRedistributable’), refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.

```
