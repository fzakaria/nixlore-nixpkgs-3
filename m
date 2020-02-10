From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Mon, 10 Feb 2020 14:31:07 +0000
Message-ID: <78640.rc377096460@nixpkgs.nixlore.dev>
In-Reply-To: <78640.patch.8022565db4a7@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.patch.8022565db4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r377096460
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -58,9 +58,8 @@ rec {
>       of the next function, and the last function returns the
>       final value.
>    */
> -  pipe = val: functions:
> -    let reverseApply = x: f: f x;
> -    in builtins.foldl' reverseApply val functions;

Let's drop this change, it's not necessary for the PR and makes code harder to read. Nix is not statically typed or have good-enough editor support that the user can discover the curried arguments.
