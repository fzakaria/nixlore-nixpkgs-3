From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pplatex: init at unstable-2015-09-14
Date: Fri, 15 Nov 2019 18:16:26 +0000
Message-ID: <73461.rc346949101@nixpkgs.nixlore.dev>
In-Reply-To: <73461.patch.a88693afaac4@nixpkgs.nixlore.dev>
References: <73461@nixpkgs.nixlore.dev> <73461.patch.a88693afaac4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73461#discussion_r346949101
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/pplatex/default.nix b/pkgs/tools/typesetting/tex/pplatex/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  pkgconfig,
> +  pcre,
> +} :
> +  stdenv.mkDerivation rec {
> +    pname = "pplatex";
> +    rev = "5cec891ad6aec0115081cdd114ae1cc4f1ed7c06";
> +
> +    version = "1.0-pre-${builtins.substring 0 6 rev}";

If you decided to switch to the latest commit instead of the tag, then the convention for the version is described here https://nixos.org/nixpkgs/manual/#sec-package-naming
```suggestion
    version = "unstable-2015-09-14";
```
