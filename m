From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] macvim: 8.2.319 -> 8.2.539
Date: Thu, 23 Apr 2020 22:32:31 +0000
Message-ID: <85321.rc414167622@nixpkgs.nixlore.dev>
In-Reply-To: <85321.patch.ee2806438919@nixpkgs.nixlore.dev>
References: <85321@nixpkgs.nixlore.dev> <85321.patch.ee2806438919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85321#discussion_r414167622
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -101,8 +95,35 @@ stdenv.mkDerivation {
> [...]
> +
> +    # All the libraries we stripped have -osx- in their name as of this time.
> +    # Assert now that this pattern no longer appears in config.mk.
> +    ( # scope variable
> +      while IFS="" read -r line; do
> +        if [[ "$line" == LDFLAGS*-osx-* ]]; then
> +          echo "ERROR: src/auto/config.mk contains reference to Nix osx library" >&2
> +          exit 1

I'm a little nervous about making this an error, because it means if ruby ever exposes another such OS-provided library via `LDFLAGS` then macvim will break again, but I'm concerned that leaving it as a warning means nobody will see it. I wish we could get this built on Hydra, but that's a non-starter due to the Xcode requirement.

Still, having said that, maybe it should be a warning anyway, as including another such library *probably* won't break the build.

Alternatively, maybe I should write my own substitute routine (`sed` expression?) that strips any library containing `-osx-` in the name.
