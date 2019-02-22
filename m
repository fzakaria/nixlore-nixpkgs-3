From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add optional manylinux1 (PEP 513) support for Python
Date: Fri, 22 Feb 2019 16:54:38 +0000
Message-ID: <55812.rc259425823@nixpkgs.nixlore.dev>
In-Reply-To: <55812.patch.12154b1788a4@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev> <55812.patch.12154b1788a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812#discussion_r259425823
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/manylinux1.nix b/pkgs/development/interpreters/python/manylinux1.nix
> @@ -0,0 +1,63 @@
> [...]
> +with pkgs;
> +
> +rec {
> +  # To be manylinux1 compatible, we have to be able to link against any of the libraries below (PEP 513)
> +  # https://www.python.org/dev/peps/pep-0513
> +  # The map shows which libraries come from which packages.
> +  libraryMap = {
> +    "libpanelw.so.5" = [ncurses5];

Good change. Actually, as it's only one package per library, there's no need for lists.
