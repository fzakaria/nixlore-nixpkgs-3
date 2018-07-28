From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Sat, 28 Jul 2018 10:07:38 +0000
Message-ID: <44136.rc205939466@nixpkgs.nixlore.dev>
In-Reply-To: <44136.rc205931267@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev> <44136.rc205931267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#discussion_r205939466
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

```
let
  assertMsgIf = pred: msg: v:
    if pred v then v else builtins.trace msg; assert false; /*never reached*/ {};
  assertMsg = pred: assertMsgIf (const pred)
in
  (assertMsg (bar != borz)) /*where to put the derivation?*/
```

It kind of inverts the flow; one could use reverse application, but it’s not clear to me what values to pipe through.
