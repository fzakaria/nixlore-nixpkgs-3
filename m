From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-surgeon: init at 0.1.17
Date: Fri, 11 Dec 2026 13:06:50 +0000
Message-ID: <528046.rc4888102586@nixpkgs.nixlore.dev>
In-Reply-To: <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
References: <528046@nixpkgs.nixlore.dev> <528046.patch.776b2ec5240e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528046#discussion_r4888102586
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211130650.37RdY6urmD3JLiOnMKZO1Cel--07PaMSryu42ytNIV4@z>

> diff --git a/pkgs/by-name/gi/git-surgeon/package.nix b/pkgs/by-name/gi/git-surgeon/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-SeXHYZwhwvkYxFHW694Cp1VKKeehxgOdfKqShuPI7M4=";
> +  };
> +
> +  cargoHash = "sha256-PbhASsdDxmVcIzV+oHIbpX70zjSeNvkwGcbhQRi88rE=";
> +
> +  nativeCheckInputs = [
> +    git

No need for a fully-fledged Git package here, so we can keep the build time closure size down.

```suggestion
    gitMinimal
```
