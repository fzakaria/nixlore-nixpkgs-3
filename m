From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 03:07:44 +0000
Message-ID: <51721.rc352404952@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc352399593@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc352399593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352404952
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,97 @@
> [...]
> +    postInstall = ''
> +      cp ../lib/gawkextlib.h $out/lib/.
> +    '';
> +  });
> +in recurseIntoAttrs {
> +
> +  # callPackage injects extra items into the root attrSet
> +  extensions = {

I think callPackage puts "override" and "overrideDerivation" into the set. Otherwise i can just import, but then we don't get the callPackage magic. Then if it's an attrSet, it needs to turn into a list somewhere, either in top-level, or once it goes to gawk-with-extensions.nix, either way, the extra items need to be removed.

New version just filters those out at the point of use.
