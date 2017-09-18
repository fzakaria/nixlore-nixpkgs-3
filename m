From: "sid-kap" <sid-kap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error in texlive-combined-2016
Date: Mon, 18 Sep 2017 14:29:00 +0000
Message-ID: <25061.c330241051@nixpkgs.nixlore.dev>
In-Reply-To: <25061@nixpkgs.nixlore.dev>
References: <25061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25061#issuecomment-330241051
X-GitHub-Login: sid-kap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I'm trying to debug this, and so I cloned nixpkgs and added an `ls` before the `rm texlinks.sh` stuff in `combine.nix` (see https://github.com/NixOS/nixpkgs/blob/0529e4d90885b4e911162e8f8be077ae22322eba/pkgs/tools/typesetting/tex/texlive/combine.nix#L71). As expected, the file `texlinks.sh` doesn't exist in `$out/share/texmf/scripts/` (though other files, such as `rubibtex.sh`, `rumakeindex.sh` and `texconfig.sh` are there).

Does anyone know which package these scripts are fetched from? (Presumably, it's one of [scheme-medium's dependencies](https://github.com/NixOS/nixpkgs/blob/0529e4d90885b4e911162e8f8be077ae22322eba/pkgs/tools/typesetting/tex/texlive/pkgs.nix#L20512).)
