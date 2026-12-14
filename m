From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 08:30:15 +0000
Message-ID: <578640.rc4910103151@nixpkgs.nixlore.dev>
In-Reply-To: <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.patch.1f443c7a2d15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4910103151
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214083015.fjyUMD6JkZxuft9xYkHYwDXuaqBNjkQxWhvZ8Xuf5QY@z>

> diff --git a/pkgs/build-support/go/fetchGoModules.nix b/pkgs/build-support/go/fetchGoModules.nix
> @@ -0,0 +1,153 @@
> [...]
> +
> +  extendDrvArgs =
> +    finalAttrs:
> +    {
> +      hash,
> +
> +      pname ? null,
> +      version ? null,

```suggestion
 
```
Optional nitpick, but I don't think specifying these is actually necessary. When not specified they just fallthrough to the derivation attrs and are in finalAttrs anyway.
