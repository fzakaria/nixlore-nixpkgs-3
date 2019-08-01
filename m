From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Thu, 01 Aug 2019 23:53:43 +0000
Message-ID: <60396.rc309939381@nixpkgs.nixlore.dev>
In-Reply-To: <60396.patch.e945c27a1778@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev> <60396.patch.e945c27a1778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#discussion_r309939381
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -14,14 +14,44 @@
> [...]
> +# Examples: ("/a/b", "") -> 1, ("/a/b", "/a") -> 1, ("/a/b", "/a/b") -> 1,
> +# ("/a/b", "/a/b/c") -> 1, ("/a/b", "/c") -> 0, ("/a/b", "/c/d/e") -> 0.
> +sub pathsAreRelated {
> +    my ($path1, $path2) = @_;
> +    my $len1 = length($path1);
> +    my $len2 = length($path2);
> +    if ($len1 == $len2) {
> +        return $path1 eq $path2;

If you have `/a/b/xxxxx` and `/a/b/c/xxx`, the function will return false, but it from the description I'd imply it should return true, right?
