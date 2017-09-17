From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glusterfs service: add support for TLS communication
Date: Sun, 17 Sep 2017 19:50:45 +0000
Message-ID: <27340.c330078689@nixpkgs.nixlore.dev>
In-Reply-To: <27340@nixpkgs.nixlore.dev>
References: <27340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27340#issuecomment-330078689
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two things: first, any value accepted by `types.path` is also accepted by `types.str` (the latter is a superset of the former). Secondly, Nix copies stuff into the store as a side-effect of evaluating them. This eval is different from module eval and may occur before option type checking, so you could still end up copying into the Nix store even if the module type-check eventually fails.
