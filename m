From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Wed, 21 Aug 2019 13:03:52 +0000
Message-ID: <66762.rc316172001@nixpkgs.nixlore.dev>
In-Reply-To: <66762.rc315070860@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev> <66762.rc315070860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#discussion_r316172001
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
> @@ -111,6 +111,38 @@ in {
> [...]
> +
> +    # MINIMIZE ALL THE THINGS!!
> +    openssl = null;
> +    readline = null;
> +    ncurses = null;
> +    gdbm = null;
> +    sqlite = null;
> +    stripConfig = true;

Sidenote: It seems you only need `python-config` if you want to reuse that version of python in another project, but building a `python3Minimal.withPackages` calling some C  bindings works just fine.
