From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Sat, 28 Jul 2018 09:52:52 +0000
Message-ID: <44136.rc205938944@nixpkgs.nixlore.dev>
In-Reply-To: <44136.rc205931267@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev> <44136.rc205931267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#discussion_r205938944
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -188,6 +188,26 @@ rec {
> [...]
> +
> +     Type:
> +       assertMsg :: Bool -> String -> Bool
> +  */
> +  assertMsg = pred: msg:
> +    if pred
> +    then true
> +    else builtins.trace msg false;

Hm, it has to do with the fact that `assert` is not really an expression (it doesn’t return a value) but a statement (that influences the state of evaluation) of sorts.

We could change it to include an assert, but that means it can’t appear in statement position any longer. Maybe that’s not bad, though.
