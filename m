From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 12:41:51 +0000
Message-ID: <528046.rc4887817718@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4887817718
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211124151.o-X43FrWGtj2YXakvs8lNa0jfGsRVmdp5c3GO5JvU5E@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    git
> +    (python3.withPackages (p: [
> +      p.pytest
> +      p.pytest-xdist
> +    ]))
> +    writableTmpDirAsHomeHook

This doesn't seem to be required. At least for me, the build is perfectly fine without having a writable home directory.
