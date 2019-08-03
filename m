From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Sat, 03 Aug 2019 09:38:01 +0000
Message-ID: <60396.rc310345840@nixpkgs.nixlore.dev>
In-Reply-To: <60396.rc309939381@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev> <60396.rc309939381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#discussion_r310345840
X-GitHub-Login: ambrop72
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

Given `/a/b/xxxxx` and `/a/b/c/xxx`, the function will indeed return false. And this is correct because the paths are not related, i.e. one is not above/below the other. See that they diverge at `xxxxx` and `c`. It is easy to see if you imagine it as path/graph. This is consistent with the description, which says the paths are related when "they are equal or one is below the other". These paths are not equal, and neither is below the other.

As for why this is the right behavior. Consider that `pathsToLink` is equal to [`/a/b/c/xxx`]. Paths related to this path (the processing of which will not be skipped) are:
- The paths above this path: "", `/a`, `/a/b`, `/a/b/c` (for this case these are all such paths).
- This path itself: `/a/b/c/xxx`.
- Paths below this path, e.g. `/a/b/c/xxx/y`, `/a/b/c/xxx/y/z`... (there is an infinite number of these).

All of these related paths must not be skipped during recursive processing as that would result in skipping paths that must not be skipped since they are "covered" by `pathsToLink`. The first point is especially important because e.g. if you skip `/a` then you effectively also skip `/a/b/c/xxx`.

Paths that are **not related** to `/a/b/c/xxx` can safely be skipped during processing, such as `/a/b/xxxxx`. Just think about it, if you only want to include `/a/b/c/xxx`, then you do not want `/a/b/xxxxx` or anything under that.

@Ma27 Sorry I don't understand what you mean. As I explained, I don't see any incorrect behavior :)
