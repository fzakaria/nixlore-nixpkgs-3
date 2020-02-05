From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Wed, 05 Feb 2020 22:39:39 +0000
Message-ID: <79171.rc375548382@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r375548382
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gettext-tools/default.nix b/pkgs/development/tools/gettext-tools/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  buildInputs = [
> +    gettext-runtime
> +    libtextstyle
> +  ] # HACK, see #10874 (and 14664)
> +    ++ stdenv.lib.optional (!stdenv.isLinux && !stdenv.hostPlatform.isCygwin) libiconv;
> +
> +  gettextNeedsLdflags = stdenv.hostPlatform.libc != "glibc" && !stdenv.hostPlatform.isMusl;

```suggestion
```

This is for setup hook.
