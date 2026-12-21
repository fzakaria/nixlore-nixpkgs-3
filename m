From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwebstart: init at 1.14.1
Date: Mon, 21 Dec 2026 18:50:30 +0000
Message-ID: <603648.rc5006267788@nixpkgs.nixlore.dev>
In-Reply-To: <603648.patch.1afec565638b@nixpkgs.nixlore.dev>
References: <603648@nixpkgs.nixlore.dev> <603648.patch.1afec565638b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603648#discussion_r5006267788
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221185030.qThWdto44hQ-Qj3KVaseLkh5PU1x190GpuLoi0SypNM@z>

> diff --git a/pkgs/by-name/op/openwebstart/package.nix b/pkgs/by-name/op/openwebstart/package.nix
> @@ -0,0 +1,256 @@
> [...]
> +      OpenWebStart normally downloads JVM runtimes at runtime. Instead of
> +      that, set `ows.jvm.manager.customSearchLocation` to
> +      `<package>/share/openwebstart/jvm-registration` in the deployment
> +      properties (`/etc/.java/deployment/deployment.properties` or
> +      `~/.config/icedtea-web/deployment.properties`) to use the nixpkgs JDK.
> +    '';
> +    homepage = "https://openwebstart.com/";
> +    changelog = "https://github.com/karakun/OpenWebStart/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/karakun/OpenWebStart/releases/tag/${finalAttrs.src.tag}";
```
