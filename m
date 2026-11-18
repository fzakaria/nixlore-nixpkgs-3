From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] lean4: 4.35.0 -> 4.37.0, unify with `leanPackages.lean4`
Date: Wed, 18 Nov 2026 15:56:06 +0000
Message-ID: <587419.rc4616882167@nixpkgs.nixlore.dev>
In-Reply-To: <587419.rc4616645143@nixpkgs.nixlore.dev>
References: <587419@nixpkgs.nixlore.dev> <587419.rc4616645143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587419#discussion_r4616882167
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118155606.NTqRIxmsPhq23F-xN40zKS4p1zeTu-PWDS7u3hxj_zw@z>

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1433,6 +1434,8 @@ mapAliases {
>    leaf = throw "'leaf' has been removed as it is unmaintained. Consider using 'fastfetch' instead"; # Added 2026-04-24
>    leafnode = throw "'leafnode' has been removed as it is unmaintained and depends on EOL library PCRE. Consider using leafnode1 instead"; # Added 2026-07-30
>    lean2 = throw "'lean2' has been removed, as it has been unmaintained upstream since October 2018 and archived upstream since June 2026. Consider using 'lean4' instead."; # Added 2026-11-17
> +  lean = warnAlias "'lean' has been renamed to/replaced by 'lean4'" lean4; # Added 2026-11-18
> +  leanPackages = warnAlias "'leanPackages' has been renamed to/replaced by 'lean4Packages'" lean4Packages; # Added 2026-11-18

Sorry, I missed #575317. I agree that there is not a strong reason to ~remove~ deprecate the `lean` alias.

My impression was that making consumers reference the more explicit `lean4`/`lean4Packages` was good practice (for if/when a new major version shows up), but it may be more of a matter of personal preference. Happy to remove that commit if others agree with that.
