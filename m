From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 02:00:40 +0000
Message-ID: <51721.rc352395345@nixpkgs.nixlore.dev>
In-Reply-To: <51721.rc352390517@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.rc352390517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352395345
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,101 @@
> [...]
> +    postInstall = ''
> +      cp ../lib/gawkextlib.h $out/lib/.
> +    '';
> +  });
> +in {
> +
> +  # callPackage injects extra items into the root attrSet
> +  full = {

Returning this as a simple list seems to cause an infinite recursion.
