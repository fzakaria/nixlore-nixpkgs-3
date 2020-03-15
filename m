From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2019 -> 2019-final
Date: Sun, 15 Mar 2020 19:02:54 +0000
Message-ID: <82199.rc392702275@nixpkgs.nixlore.dev>
In-Reply-To: <82199.rc392685103@nixpkgs.nixlore.dev>
References: <82199@nixpkgs.nixlore.dev> <82199.rc392685103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82199#discussion_r392702275
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/fixHashes.awk b/pkgs/tools/typesetting/tex/texlive/fixHashes.awk
> @@ -0,0 +1,23 @@
> +#!/usr/bin/env gawk -f

@bhipple Nice catch. I was, actually, not completely happy with the shebang because gawk may not be installed in the system. The updated version uses nix-shell in shebang to address both of the issues.
