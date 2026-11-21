From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rhine-music: init at 1.3.25
Date: Sat, 21 Nov 2026 11:30:43 +0000
Message-ID: <587941.rc4652245337@nixpkgs.nixlore.dev>
In-Reply-To: <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
References: <587941@nixpkgs.nixlore.dev> <587941.patch.1769f07c087b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587941#discussion_r4652245337
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121113043.RmhiWXlpnN_Cisq7-tBLdtprD1t4qDZ5TDuh6yU4jp0@z>

> diff --git a/pkgs/by-name/rh/rhine-music/package.nix b/pkgs/by-name/rh/rhine-music/package.nix
> @@ -0,0 +1,156 @@
> [...]
> +    homepage = "https://github.com/MikeQu223/Rhine-Music-Database";
> +    license = with lib.licenses; [
> +      mit
> +      mpl11
> +      mpl20
> +      boost
> +      ofl
> +      unfree

`vendor/taglib` is dual-licensed MPL-1.1 / LGPL-2.1, so let's add `lgpl21Only` to `meta.license`, and add `meta.changelog`:

```suggestion
    changelog = "https://github.com/MikeQu223/Rhine-Music-Database/releases/tag/v${finalAttrs.version}";
    license = with lib.licenses; [
      mit
      mpl11
      lgpl21Only
      mpl20
      boost
      ofl
      unfree
    ];
```
