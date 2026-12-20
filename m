From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Sun, 20 Dec 2026 17:25:24 +0000
Message-ID: <473285.rc4994134106@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.be935b1d6bb7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r4994134106
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220172524.TuSembdIGkK5rZkZ1ezNfgwtPMce1Y3cVhAaenmCKyw@z>

> diff --git a/pkgs/by-name/je/jelu/package.nix b/pkgs/by-name/je/jelu/package.nix
> @@ -0,0 +1,154 @@
> [...]
> +      It provides an alternative to online services like Goodreads, giving you
> +      full control over your reading data.
> +    '';
> +    homepage = "https://github.com/bayang/jelu";
> +    changelog = "https://github.com/bayang/jelu/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ m0streng0 ];
> +    platforms = lib.intersectLists jdk17.meta.platforms gradle.meta.platforms;

```suggestion
    platforms = jdk17.meta.platforms;
```
They should be the same
