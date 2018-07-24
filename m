From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Tue, 24 Jul 2018 05:35:04 +0000
Message-ID: <44047.rc204628185@nixpkgs.nixlore.dev>
In-Reply-To: <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev> <44047.patch.475c7c591780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#discussion_r204628185
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
> @@ -62,3 +62,59 @@ postPatchMkspecs() {
> [...]
> +	# Lists all plugin paths for current Qt for given buildInputs and propagatedBuildInputs
> +	local i
> +	local _i
> +	local o
> +	local inputs
> +
> +	# FIXME : this causes output path cycles...
> +	# I am unsure if it is even needed, though.

Oh, and there's this...

I'm not sure I need to do this, but maybe I need, otherwise some parts may be missing.

The situation I'm thinking about is just like how `qtbase` has `dev` and `bin`. When you `buildInputs = [ qt5.qtbase ]` you get `qt5.qtbase.dev`. This is fine, except the plugins are in `qt5.qtbase.bin`, which won't get figured out. This is why I'm forcibly adding it to `nix-support/qt-plugin-paths` at build time.

I'll have to first wrap my mind around what the error is, then figure out something.

```
cycle detected in the references of '/nix/store/dkaprffmpi2aql8c0a2kxsid9pfvf5zj-qtsvg-5.11.1' from '/nix/store/v91n5pqk908brijpcd23wfrp4pkrg5g0-qtsvg-5.11.1-bin'
```
