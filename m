From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kage: init at 0.20.0
Date: Fri, 18 Dec 2026 09:56:40 +0000
Message-ID: <554077.rc4975796934@nixpkgs.nixlore.dev>
In-Reply-To: <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
References: <554077@nixpkgs.nixlore.dev> <554077.patch.bad09fc7c979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554077#discussion_r4975796934
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218095640.tFcdqNxwByEzhiyozEQfvIvx_g4j_B5izc6hixzOHto@z>

> diff --git a/pkgs/by-name/ka/kage/package.nix b/pkgs/by-name/ka/kage/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +
> +  subPackages = [ "." ];
> +
> +  __structuredAttrs = true;
> +
> +  env.CGO_ENABLED = 1;
> +
> +  ldflags = [ "-X github.com/jim-ww/kage/version.Version=${finalAttrs.version}" ];

I personally recommend for this kind of lists to expand these to the following, so new arguments that may rise in the future will have a smaller diff:

```suggestion
  ldflags = [
    "-X github.com/jim-ww/kage/version.Version=${finalAttrs.version}"
  ];
```
