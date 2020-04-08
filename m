From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: correct metadata for repology
Date: Wed, 08 Apr 2020 11:44:19 +0000
Message-ID: <84666.c610910447@nixpkgs.nixlore.dev>
In-Reply-To: <84666@nixpkgs.nixlore.dev>
References: <84666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84666#issuecomment-610910447
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should fix that. `nix-env` should be agnostic to how the derivation name is structured. Instead we should write a nix expression that uses `lib.getName` and `lib.getVersion`, which use `pname` and `version` if available.

I don't plan to work on that myself though, and for now having nixpkgs-update working is more important than a nice derivation name. Thanks for looking into this!
