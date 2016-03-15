From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [meta] The perfect ruby development platforms
Date: Tue, 15 Mar 2016 21:59:48 +0000
Message-ID: <13945.c197044320@nixpkgs.nixlore.dev>
In-Reply-To: <13945@nixpkgs.nixlore.dev>
References: <13945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13945#issuecomment-197044320
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ruby projects often have private git repos listed as dependencies. Right now the only way for nix to find these is if they are pre-loaded in the store with nix-prefetch-git (because of sandboxing, nix-daemon doesn't have access to the SSH_AUTH_SOCK). It's possible to use bundix to do that but I am not sure how to just to the pre-fetching step. Also, hydra..

`fetchgitPrivate` (defined in [`pkgs/build-support/fetchgit/private.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/fetchgit/private.nix)) should work (though I haven't used it yet).
