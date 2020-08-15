From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python: propagate makeWrapper arguments
Date: Sat, 15 Aug 2020 09:57:20 +0000
Message-ID: <83321.rc470960975@nixpkgs.nixlore.dev>
In-Reply-To: <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
References: <83321@nixpkgs.nixlore.dev> <83321.patch.af1c62d52aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83321#discussion_r470960975
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh b/pkgs/development/interpreters/python/hooks/propagate-wrapper-args.sh
> @@ -0,0 +1,20 @@
> +# Hook that propagates wrapper arguments up to the
> +# python interpreter buildEnv environment.
> +echo "Sourcing propagate-wrapper-args.sh"
> +
> +propagateWrapperArgsHook() {

As I mentioned in my first comment, I think the various wrapper hooks should write to `make-wrapper-args`. @jtojnar @worldofpeace @ttuegel what do you think?
