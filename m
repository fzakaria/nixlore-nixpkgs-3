From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Salt minion improvements
Date: Mon, 16 Jul 2018 02:25:45 +0000
Message-ID: <41977.c405137162@nixpkgs.nixlore.dev>
In-Reply-To: <41977@nixpkgs.nixlore.dev>
References: <41977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41977#issuecomment-405137162
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, to me it looks like the list is already ordered from specific to less specific: https://github.com/NixOS/nixpkgs/blob/f1fbf818c4a94c67fcdb171ba00f1fef4a0aef2a/nixos/modules/programs/environment.nix#L26-L30

The way I decided to use `environment.profiles` was by trying to use the exact same `$PATH` that nixpkgs sets up, which doesn't reverse the list:
https://github.com/NixOS/nixpkgs/blob/f1fbf818c4a94c67fcdb171ba00f1fef4a0aef2a/nixos/modules/config/shells-environment.nix#L17-L20

That code is invoked for `$PATH` by this code:
https://github.com/NixOS/nixpkgs/blob/f1fbf818c4a94c67fcdb171ba00f1fef4a0aef2a/nixos/modules/programs/environment.nix#L33-L34
