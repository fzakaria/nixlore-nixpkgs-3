From: "alexpeits" <alexpeits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.shellFor with hoogle enabled fails with null dependencies
Date: Sat, 14 Mar 2020 20:24:59 +0000
Message-ID: <82245.c599130891@nixpkgs.nixlore.dev>
In-Reply-To: <82245@nixpkgs.nixlore.dev>
References: <82245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82245#issuecomment-599130891
X-GitHub-Login: alexpeits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly what causes the issue is this warning message https://github.com/NixOS/nixpkgs/blob/001be890f78f04df86938f44c0761676e299ceac/pkgs/development/haskell-modules/hoogle.nix#L66-L69
(if I remove the `concatMapStringsSep` call it works). Seems like `packages` is a list which contains a `null` for some reason that I can't figure out, but I'll look into it a bit more
