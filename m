From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Sun, 04 Nov 2018 09:22:34 +0000
Message-ID: <44136.rc230581168@nixpkgs.nixlore.dev>
In-Reply-To: <44136.patch.eca136ab1754@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev> <44136.patch.eca136ab1754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#discussion_r230581168
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/asserts.nix b/lib/asserts.nix
> @@ -0,0 +1,44 @@
> [...]
> +     Type:
> +       assertMsg :: Bool -> String -> Bool
> +  */
> +  # TODO(Profpatsch): add tests that check stderr
> +  assertMsg = pred: msg:
> +    if pred
> +    then true
> +    else builtins.trace msg false;

What about `else throw "Assertion failed: ${msg}"` instead? Using `trace` will log with `lvlError` and thus might be filtered out (eg. on Hydra, where only C++ exceptions are captured), `throw` on the other hand is fatal (at least until used with `tryEval`, but the same can be used for assertions anyway, so no need to `abort`).
