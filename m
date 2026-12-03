From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] buildEnv: enable strictDeps
Date: Thu, 03 Dec 2026 15:11:56 +0000
Message-ID: <555734.c7382731863@nixpkgs.nixlore.dev>
In-Reply-To: <555734@nixpkgs.nixlore.dev>
References: <555734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555734#issuecomment-7382731863
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203151156.AXQygaqYYlORATHllol3iiSMAxQ9_43aOAoScuTb5mU@z>

Thanks for the extensive testing!

>     * `github-linguist` uses `./.` as source (containing the nix file), so it doesn't eval identically after disabling `strictDeps`, which then causes different order of generated samples, no `strictDeps` related changes

Ah, interesting, that was one of the wobbly packages I encountered in https://github.com/NixOS/nixpkgs/pull/595670 . I thought it was "just" irreproducible for some reason, but it's good to have an explanation so I don't have to revisit it :)
 
> `ibus-with-plugins`, however, is an actual problem. The wrappers loose gsettings-schemas in `XDG_DATA_DIRS`. This needs `glib` in nativeBuildInputs.

We can fix that in advance I suppose? Edit: huh, it seems I already had a branch with a fix for that but forgot all about it.

I'm a bit under the weather so I'm not feeling like merging any big things right now, but it looks like we can reasonably move ahead Soon (TM).
