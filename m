From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] now-cli: init at 11.4.6
Date: Thu, 11 Oct 2018 19:01:24 +0000
Message-ID: <48193.rc224566994@nixpkgs.nixlore.dev>
In-Reply-To: <48193.patch.e3b313bb59f4@nixpkgs.nixlore.dev>
References: <48193@nixpkgs.nixlore.dev> <48193.patch.e3b313bb59f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48193#discussion_r224566994
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/now-cli/default.nix b/pkgs/development/web/now-cli/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    # thus, it contains hardcoded offsets.
> +    # patchelf shifts these locations when it expands headers.
> +
> +    # this could probably be generalised into allowing any program packaged
> +    # with zeit/pkg to be run on nixos.
> +
> +  preFixup = let
> +    libPath = lib.makeLibraryPath [stdenv.cc.cc.lib];

`makeLibraryPath` already takes the `.lib` output if it exists, so you can remove that.
