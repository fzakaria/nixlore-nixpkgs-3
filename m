From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adding new package: pyre-check (untested)
Date: Sun, 20 May 2018 16:12:58 +0000
Message-ID: <40809.rc189463424@nixpkgs.nixlore.dev>
In-Reply-To: <40809.patch.90b135dd947b@nixpkgs.nixlore.dev>
References: <40809@nixpkgs.nixlore.dev> <40809.patch.90b135dd947b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40809#discussion_r189463424
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pyre-check/default.nix b/pkgs/development/tools/pyre-check/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # installPhase = ''
> +  # '';
> +
> +  meta = {
> +    homepage = https://pyre-check.org/;
> +    description = "A performant type-checker for Python 3";
> +    license = stdenv.lib.licenses.mit;
> +    platforms = with stdenv.lib.platforms; unix;

Generally, when adding a new package, it's expected that you'll volunteer to maintain it by adding yourself to this file:
https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix

and adding a `maintainers = with stdenv.lib.maintainers; [ bbarker ];`
