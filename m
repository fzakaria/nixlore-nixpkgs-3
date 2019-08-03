From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Sat, 03 Aug 2019 12:04:05 +0000
Message-ID: <60396.rc310349275@nixpkgs.nixlore.dev>
In-Reply-To: <60396.rc309939381@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev> <60396.rc309939381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#discussion_r310349275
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

> @Ma27 Sorry I don't understand what you mean. As I explained, I don't see any incorrect behavior :)

Well, I actually agree with you, I just didn't explain this as good as you did :D 

I probably misinterpreted aszlig's comment as I guessed that with the `xxx{,xx}` being a file the function **might** be supposed to return true if the directory paths match and I tried to explain that this won't happen as `$path2` is a directory path from `pathsToLink`.

So I guess we mean the same (a.k.a. that the current implementation is appropriate), my previous comment wasn't sufficiently well-phrased :)
