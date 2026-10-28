From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] modular-services: add user creation/spec support
Date: Wed, 28 Oct 2026 23:37:21 +0000
Message-ID: <579760.rc4407213931@nixpkgs.nixlore.dev>
In-Reply-To: <579760.patch.2802c054336a@nixpkgs.nixlore.dev>
References: <579760@nixpkgs.nixlore.dev> <579760.patch.2802c054336a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579760#discussion_r4407213931
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261028233721.ltHQuFjwxvGjtxb25pr7lwrhjQRt47k9ASu4uLHYF20@z>

> diff --git a/pkgs/build-support/testers/modular-service-compliance.nix b/pkgs/build-support/testers/modular-service-compliance.nix
> @@ -52,9 +94,173 @@ let
> [...]
> +    unsupported here, and is caught by testIdentityUnsupportedNull.
> +  */
> +  userSupport =
> +    let
> +      svc = evalResult.config.identity-plain or { };
> +      v = if svc ? identity then svc.identity.user else null;
> +    in
> +    (builtins.tryEval v).success && v != null;

Try not to use `tryEval`. Falling back like that is convenient but too magical.
If for some unrelated reason the probe fails, it won't be caught by the suite.

If you were to require that the caller provides a `userSupport` bool themselves, then it will blow up in exactly the way that a test should, showing clearly that something is wrong instead of failing silently.
