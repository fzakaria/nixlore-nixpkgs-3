From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] datadog-agent: 6.9.0 -> 6.10.0
Date: Thu, 28 Feb 2019 18:34:10 +0000
Message-ID: <56523.rc261327202@nixpkgs.nixlore.dev>
In-Reply-To: <56523.patch.2d178c80d657@nixpkgs.nixlore.dev>
References: <56523@nixpkgs.nixlore.dev> <56523.patch.2d178c80d657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56523#discussion_r261327202
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/6.nix b/pkgs/tools/networking/dd-agent/6.nix
> @@ -51,6 +51,8 @@ in buildGoPackage rec {
>      sed -e "s|PyChecksPath =.*|PyChecksPath = \"$bin/${python.sitePackages}\"|" \
>          -e "s|distPath =.*|distPath = \"$bin/share/datadog-agent\"|" \
>          -i cmd/agent/common/common_nix.go
> +    sed -e "s|/bin/hostname|/run/current-system/sw/bin/hostname|" \

```suggestion
    sed -e "s|/bin/hostname|${lib.getBin hostname}/bin/hostname|" \
```

Add both `lib` and `hostname` as arguments.
