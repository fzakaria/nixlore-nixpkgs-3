From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Thu, 19 Nov 2026 04:32:56 +0000
Message-ID: <587419.rc4624351452@nixpkgs.nixlore.dev>
In-Reply-To: <587419.rc4616645143@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev> <587419.rc4616645143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#discussion_r4624351452
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119043256.hYXiHUIpWcLJREDsbY-1ge9glCQwDKHKvAuxMT8y3f4@z>

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1433,6 +1434,8 @@ mapAliases {
>    leaf = throw "'leaf' has been removed as it is unmaintained. Consider using 'fastfetch' instead"; # Added 2026-04-24
>    leafnode = throw "'leafnode' has been removed as it is unmaintained and depends on EOL library PCRE. Consider using leafnode1 instead"; # Added 2026-07-30
>    lean2 = throw "'lean2' has been removed, as it has been unmaintained upstream since October 2018 and archived upstream since June 2026. Consider using 'lean4' instead."; # Added 2026-11-17
> +  lean = warnAlias "'lean' has been renamed to/replaced by 'lean4'" lean4; # Added 2026-11-18
> +  leanPackages = warnAlias "'leanPackages' has been renamed to/replaced by 'lean4Packages'" lean4Packages; # Added 2026-11-18

I dropped the rename commit. This PR already changes a lot, and indeed `lean` and `leanPackages` are perfectly sensible names.

*Maybe* things could be set up slightly differently, for example with `leanPackages` being an alias for `lean4Packages` and the inner attribute being just `lean` (giving `lean4Packages.lean`). But I don't think now is the time to worry about that.
