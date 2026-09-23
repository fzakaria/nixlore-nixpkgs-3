From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rudof: init at 0.3.56
Date: Wed, 23 Sep 2026 20:14:45 +0000
Message-ID: <566247.rc4086861482@nixpkgs.nixlore.dev>
In-Reply-To: <566247.patch.ab516cb4e007@nixpkgs.nixlore.dev>
References: <566247@nixpkgs.nixlore.dev> <566247.patch.ab516cb4e007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566247#discussion_r4086861482
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260923201445.8VGn2Ks-H6LecF2KqT8EeX79EMCt16ZssaxkQ4hGJKM@z>

> diff --git a/pkgs/by-name/ru/rudof/package.nix b/pkgs/by-name/ru/rudof/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  meta = {
> +    description = "RDF and Knowledge Graphs processing tool";
> +    homepage = "https://rudof-project.github.io/";
> +    changelog = "https://github.com/rudof-project/rudof/releases/tag/${finalAttrs.version}";
> +    license = with lib.licenses; [
> +      asl20
> +      mit
> +    ];

```suggestion
    license =
      with lib.licenses;
      OR [
        asl20
        mit
      ];
```
Since either license works, at the end user's discretion, we can use `lib.licenses.OR` here.
