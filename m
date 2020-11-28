From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildEnv: Skip paths excluded by pathsToLink as soon as they are encountered.
Date: Sat, 28 Nov 2020 18:01:41 +0000
Message-ID: <60396.rc532089016@nixpkgs.nixlore.dev>
In-Reply-To: <60396.patch.e945c27a1778@nixpkgs.nixlore.dev>
References: <60396@nixpkgs.nixlore.dev> <60396.patch.e945c27a1778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60396#discussion_r532089016
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/builder.pl b/pkgs/build-support/buildenv/builder.pl
> @@ -14,14 +14,44 @@
> [...]
> +    my $len1 = length($path1);
> +    my $len2 = length($path2);
> +    if ($len1 == $len2) {
> +        return $path1 eq $path2;
> +    } elsif ($len1 < $len2) {
> +        return $path1 eq substr($path2, 0, $len1) && substr($path2, $len1, 1) eq "/";
> +    } else {
> +        return $path2 eq substr($path1, 0, $len2) && substr($path1, $len2, 1) eq "/";

I looked at this again and there is one corner case left: `('/a', '/') -> 0`

```suggestion
        return $path1 eq substr($path2, 0, $len1) && substr($path2, $len1 == 1 ? 0 : $len1, 1) eq "/";
    } else {
        return $path2 eq substr($path1, 0, $len2) && substr($path1, $len2 == 1 ? 0 : $len2, 1) eq "/";
```
