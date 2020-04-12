From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtkit: 0.11 -> 0.13
Date: Sun, 12 Apr 2020 01:31:23 +0000
Message-ID: <85030.rc407131489@nixpkgs.nixlore.dev>
In-Reply-To: <85030.patch.f9ac4948919b@nixpkgs.nixlore.dev>
References: <85030@nixpkgs.nixlore.dev> <85030.patch.f9ac4948919b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85030#discussion_r407131489
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/rtkit/default.nix b/pkgs/os-specific/linux/rtkit/default.nix
> @@ -1,43 +1,46 @@
> [...]
> -  ];
> -
>    patches = [
> -    # Drop removed ControlGroup stanza
>      (fetchpatch {
> -      url = "http://git.0pointer.net/rtkit.git/patch/?id=6c28e20c0be2f616a025059fda0ffac84e7f4f17";
> -      sha256 = "0lsxk5nv08i1wjb4xh20i5fcwg3x0qq0k4f8bc0r9cczph2sv7ck";
> +      url = "https://patch-diff.githubusercontent.com/raw/heftig/rtkit/pull/19.patch";

This URL isn't stable if pull request 19 gets rebased/updated; it will produce a different sha256.  Instead let's use the commit:

```suggestion
      url = "https://github.com/heftig/rtkit/commit/7d62095b94f8df3891c984a1535026d2658bb177.patch";
```
