From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Mon, 26 Nov 2018 02:02:00 +0000
Message-ID: <50342.rc236104957@nixpkgs.nixlore.dev>
In-Reply-To: <50342.rc236012311@nixpkgs.nixlore.dev>
References: <50342@nixpkgs.nixlore.dev> <50342.rc236012311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342#discussion_r236104957
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -1,6 +1,8 @@
>  with import ../lib;
>  
> -{ nixpkgs ? { outPath = cleanSource ./..; revCount = 130979; shortRev = "gfedcba"; }
> +# `revCount` and `shortRev` are placeholders, that should be filled
> +# automatically for releases by passing the `nixpkgs` argument
> +{ nixpkgs ? { outPath = cleanSourceForImport ./..; revCount = 654321; shortRev = "gfedcba"; }

@grahamc Are you sure about that? I ran `git log -p nixos/release.nix` before writing this comment, and it was set to `56789` since May 2014 before 18.03 cut-off (and before that it was set to `5678` since Oct 2013, and before that to a mix of `1234` for `nixosSrc` and `5678` for `nixpkgs`), and it hasn't been updated when cutting out 18.09. This is the reason why I thought @vcunat's updating it when 18.03 was cut was potentially a mistake, but…?
