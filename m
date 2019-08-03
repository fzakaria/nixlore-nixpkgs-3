From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Sat, 03 Aug 2019 02:03:25 +0000
Message-ID: <60396.rc310334888@nixpkgs.nixlore.dev>
In-Reply-To: <60396.rc309939381@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev> <60396.rc309939381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#discussion_r310334888
X-GitHub-Login: Ma27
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

Correct me if I'm wrong, but if I see this correctly, this problem won't appear in our implementation as `$path2` is always an element from `$pathsToLink`. So if `$path1` is related to `$path2` (the path to link) and has the same size as `$path2`, your scenario shouldn't appear, right? At least that's how I understood the code and interpreted `Determine if a path is related to any of the paths in pathsToLink` :)
