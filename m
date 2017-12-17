From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Tidy up the Coq package sets
Date: Sun, 17 Dec 2017 13:35:29 +0000
Message-ID: <32737.c352256112@nixpkgs.nixlore.dev>
In-Reply-To: <32737@nixpkgs.nixlore.dev>
References: <32737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32737#issuecomment-352256112
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you know if there is a way to inherit all attributes from a set? Currently the line `inherit (callPackage ./coq-packages.nix {}) …;` repeats all the attributes.

Not an answer to this question, but we could also go the same route as `ocamlPackages` which recently moved from top-level to `ocaml-ng`, with some aliases kept for compatibility, although I must say that this change confused me until I found where new package sets were hiding.
