From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 16:47:29 +0000
Message-ID: <25304.c298371469@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298371469
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, so we'd have `nix-build` always check meta, `nix-env` wouldn't check it, and Hydra would only check when building the tarball? I guess that isn't awful, although it does (by design) make things behave a little differently in potentially confusing ways. How do I distinguish between `nix-build` and `nix-env` (also, what would `nix-shell` do?) with an env var?
