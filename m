From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ldc-1.17.0 fails to build
Date: Tue, 07 Jan 2020 08:44:22 +0000
Message-ID: <76973.c571491471@nixpkgs.nixlore.dev>
In-Reply-To: <76973@nixpkgs.nixlore.dev>
References: <76973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76973#issuecomment-571491471
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `-J` flag is needed for https://github.com/NixOS/nixpkgs/blob/a012d5eebba466d778945573295b22b2a0a1f3fd/pkgs/development/compilers/ldc/default.nix#L53

Could we copy the file to a build system’s natural directory like `src` or something, so that the flag could be omitted?
