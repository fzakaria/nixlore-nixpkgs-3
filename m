From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navi: init 2.1.1
Date: Sat, 14 Mar 2020 20:48:24 +0000
Message-ID: <82476.rc392618118@nixpkgs.nixlore.dev>
In-Reply-To: <82476.rc392607748@nixpkgs.nixlore.dev>
References: <82476@nixpkgs.nixlore.dev> <82476.rc392607748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82476#discussion_r392618118
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navi/default.nix b/pkgs/applications/misc/navi/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  '';
> +  buildInputs = [ makeWrapper ];
> +
> +  meta = with stdenv.lib; {
> +    description = "An interactive cheatsheet tool for the command-line";
> +    homepage = "https://github.com/denisidoro/navi";
> +    license = licenses.asl20;
> +    platforms = platforms.linux;

Looking at the README, it clearly supports at least Darwin. The best approach here is to use common sense, and err in the side of being over-broad, to prevent cases where somebody wants to use a package that would otherwise work, but they’re told they’re not allowed to.

So in this case I suggest platforms.unix.
