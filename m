From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Loads qt plugin paths as registered...
Date: Sat, 09 Feb 2019 21:27:11 +0000
Message-ID: <44047.rc255314256@nixpkgs.nixlore.dev>
In-Reply-To: <44047.rc204628185@nixpkgs.nixlore.dev>
References: <44047@nixpkgs.nixlore.dev> <44047.rc204628185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44047#discussion_r255314256
X-GitHub-Login: ttuegel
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

> The situation I'm thinking about is just like how `qtbase` has `dev` and `bin`.

This is the situation for almost all libraries. I noticed that you hardcoded the dependency on `qtbase` below; wouldn't we need to do this for all Qt libraries? (Missing the plugins from `qtbase` is the usually the only problem that is fatal, but missing the plugins from other libraries still leads to strange behavior and missing features.)
