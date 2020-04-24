From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: init at 2020-04-24
Date: Fri, 24 Apr 2020 17:58:49 +0000
Message-ID: <85930.rc414761071@nixpkgs.nixlore.dev>
In-Reply-To: <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
References: <85930@nixpkgs.nixlore.dev> <85930.patch.5db5f2fc4e5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85930#discussion_r414761071
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dotnet-modules/python-language-server/default.nix b/pkgs/development/dotnet-modules/python-language-server/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  dontStrip = true;
> +
> +  meta = {
> +    description = "Microsoft Language Server for Python";
> +    homepage = "https://github.com/microsoft/python-language-server";
> +    license = stdenv.lib.licenses.asl20;
> +    maintainers = with stdenv.lib.maintainers; [ thomasjm ];

You need to add yourself as a maintainer in order to make ofborg (slightly more) happy. See the instructions at the top of this file: https://github.com/NixOS/nixpkgs/blob/master/maintainers/maintainer-list.nix.

EDIT: And preferably, do it in another commit: `maintainers: add thomasjm`.
