From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Disallow references to nativeBuildInputs
Date: Mon, 29 Oct 2018 19:40:35 +0000
Message-ID: <49417.c434050842@nixpkgs.nixlore.dev>
In-Reply-To: <49417@nixpkgs.nixlore.dev>
References: <49417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49417#issuecomment-434050842
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh haha. I completely missed the `lib.subtractLists` call. Oops!

Then the question is whether this is blacklist approach better than the whitelist approach. My guess is what we *really* want is nix-level propagation logic and a whitelist based on that. (Note that `bootstrap-tools` would never be run-time dependency through propagatation.) In the meantime, the blacklist approach is more permissive in not disallowing things that should be propagated, so :+1:  from me.

I really need to a get a hydra job up where I a) do `strictDeps` everywhere b) ensure all stdenv deps can be cross compiled too :). Time to write the RFC!
