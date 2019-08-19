From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Minimal: Add top-level for a minimal Python 3 build
Date: Mon, 19 Aug 2019 07:30:26 +0000
Message-ID: <66762.rc315070860@nixpkgs.nixlore.dev>
In-Reply-To: <66762.patch.99e6ca2bdc58@nixpkgs.nixlore.dev>
References: <66762@nixpkgs.nixlore.dev> <66762.patch.99e6ca2bdc58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66762#discussion_r315070860
X-GitHub-Login: Mic92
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

Does this prevent building c extensions or embed this version of python in some projects depending on `python-config`?
