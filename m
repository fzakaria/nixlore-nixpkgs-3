From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwebstart: init at 1.14.1
Date: Mon, 21 Dec 2026 18:50:34 +0000
Message-ID: <603648.rc5006268465@nixpkgs.nixlore.dev>
In-Reply-To: <603648.patch.1afec565638b@nixpkgs.nixlore.dev>
References: <603648@nixpkgs.nixlore.dev> <603648.patch.1afec565638b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603648#discussion_r5006268465
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221185034.VkAXEcuwkTnIKCDKa6_68-Ucfsty-Rnf0MiI_gEA5dE@z>

> diff --git a/pkgs/by-name/op/openwebstart/package.nix b/pkgs/by-name/op/openwebstart/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +      PYEOF
> +      runHook postInstall
> +    '';
> +
> +    meta = {
> +      description = "IcedTea-Web 2.x fat jar, the Java Web Start (JNLP) core used by OpenWebStart";
> +      homepage = "https://github.com/AdoptOpenJDK/IcedTea-Web";
> +      changelog = "https://github.com/AdoptOpenJDK/IcedTea-Web/releases/tag/icedtea-web-${finalAttrs.version}";

```suggestion
      changelog = "https://github.com/AdoptOpenJDK/IcedTea-Web/releases/tag/${finalAttrs.src.tag}";
```
