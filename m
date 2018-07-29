From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/trivial: add assertMsg and assertMsgOneOf
Date: Sun, 29 Jul 2018 18:52:09 +0000
Message-ID: <44136.rc205983681@nixpkgs.nixlore.dev>
In-Reply-To: <44136.rc205931267@nixpkgs.nixlore.dev>
References: <44136@nixpkgs.nixlore.dev> <44136.rc205931267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44136#discussion_r205983681
X-GitHub-Login: infinisil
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

Oh right, makes sense
