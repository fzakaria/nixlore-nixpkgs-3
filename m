From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sable-desktop: init at 26.12.3
Date: Tue, 20 Oct 2026 09:49:28 +0000
Message-ID: <573087.rc4323653580@nixpkgs.nixlore.dev>
In-Reply-To: <573087.patch.bb18ce6d9523@nixpkgs.nixlore.dev>
References: <573087@nixpkgs.nixlore.dev> <573087.patch.bb18ce6d9523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573087#discussion_r4323653580
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261020094928.m3jvlB_oye0poPaqTfc641vJcVORznhE6f7swezHXKo@z>

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,250 @@
> [...]
> +    version = "152.0.6";
> +    gitRevision = "708dc14";
> +    chromiumVersion = "152.0.7977.83";
> +    srcHashes = {
> +      x86_64-linux = "sha256-2vjCtuY3h9apHWZiBaikUhQZk36rr0dyNzjIaupxNb0=";
> +      aarch64-linux = "sha256-aiRI7MzgGrJJUTH3VKHHWkkzOqFnipXLeU3+FmzEd9I=";
> +    };
> +  };

No. Pinning Chromium is a bad idea. The version you're pinning is already EOL and has accumulated several critical-rated security issues.

There are ongoing efforts to remove outdated versions of Chromium from nixpkgs (e.g. https://github.com/NixOS/nixpkgs/issues/559231) for this exact reason, and we really shouldn't introduce new instances of this antipattern.

That said, cef-rs can be patched to ignore the version mismatch, which, in my experience, most of the time works just fine.
