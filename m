From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/firejail: add wrappedPackages option
Date: Wed, 03 Oct 2018 08:35:09 +0000
Message-ID: <45469.rc222226197@nixpkgs.nixlore.dev>
In-Reply-To: <45469.patch.a85e19bc6a81@nixpkgs.nixlore.dev>
References: <45469@nixpkgs.nixlore.dev> <45469.patch.a85e19bc6a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45469#discussion_r222226197
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
> @@ -20,13 +19,37 @@ let
> [...]
> +      name = "firejail-" + pkg.name;
> +      paths = [ pkg ];
> +      buildInputs = with pkgs; [ tree ];
> +      postBuild = ''
> +        for bin in $(find "$out/bin" -type l); do
> +        oldbin="$(readlink "$bin")"
> +        rm "$bin"
> +        cat <<_EOF >"$bin"

Instead of manually creating shell scripts (they are admittedly basic), just use makeWrapper.

```
  makeWrapper $bin /run/wrappers/bin/firejail \
    --argv0 $bin \
    --add-flags $oldbin
```
