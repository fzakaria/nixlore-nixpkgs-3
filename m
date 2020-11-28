From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Sat, 28 Nov 2020 17:57:33 +0000
Message-ID: <60396.rc532088617@nixpkgs.nixlore.dev>
In-Reply-To: <60396.rc309939381@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev> <60396.rc309939381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#discussion_r532088617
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

First of all sorry for not getting back to you for so long. I was pretty much swamped with notifications and only recently cleared all of them, which is why I got one now from the stale bot.

You're right, that in this case it doesn't really matter and what I should have probably emphasized on was that I was referring to the fact that both paths have the same length. In practice however as you said: It doesn't matter.
