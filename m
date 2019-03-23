From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corretto8: init at 8.202.08.2
Date: Sat, 23 Mar 2019 06:05:22 +0000
Message-ID: <55156.rc268383743@nixpkgs.nixlore.dev>
In-Reply-To: <55156.rc268383322@nixpkgs.nixlore.dev>
References: <55156@nixpkgs.nixlore.dev> <55156.rc268383322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55156#discussion_r268383743
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/corretto.nix b/pkgs/development/compilers/openjdk/corretto.nix
> @@ -0,0 +1,88 @@
> [...]
> +      (fetchpatch {
> +        url = "http://icedtea.classpath.org/hg/icedtea8/raw-file/cea1a48810dd/patches/pr3597.patch";
> +        sha256 = "1dy79l5jq8npdx35i9aq9xai5lz9k35db65phkvham69ch4564g7";
> +      })
> +
> +      # Some minor patches to OpenJDK to get everything building; taken from:
> +      #   https://github.com/corretto/corretto-8/issues/23
> +      ./corretto.patch

I think I'll keep it; if it was more than 2 lines, I'd fetch it, but as-is I think it's pretty small.
