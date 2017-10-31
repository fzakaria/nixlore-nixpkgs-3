From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchzip and friends: Set "name" to "source" by default"
Date: Tue, 31 Oct 2017 15:20:46 +0000
Message-ID: <31004.c340796748@nixpkgs.nixlore.dev>
In-Reply-To: <31004@nixpkgs.nixlore.dev>
References: <31004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31004#issuecomment-340796748
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@orivej For the motivation, see Domen's NixCon talk. We currently have 5 different names/store paths generated for the same tree (in builtins.fetchTarball, builtins.fetchGit, Nixpkgs nix-prefetch-git, Hydra nix-prefetch-git, or using ./.). Thus, for example, the same tree built via `builtins.fetchGit ./.` will produce a different store path than when built by Hydra. This patch is part of making them the same.
