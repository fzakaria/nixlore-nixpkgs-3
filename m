From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] icedtea_web: 1.7.1 -> 1.8.3 (fixes CVE-2019-10185, CVE-2019-10181, CVE-2019-10182)
Date: Mon, 12 Aug 2019 01:21:55 +0000
Message-ID: <66422.rc312764660@nixpkgs.nixlore.dev>
In-Reply-To: <66422@nixpkgs.nixlore.dev>
References: <66422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66422#discussion_r312764660
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7227,6 +7227,8 @@ in
>    adoptopenjdk-bin = adoptopenjdk-hotspot-bin-11;
>    adoptopenjdk-jre-bin = adoptopenjdk-jre-hotspot-bin-11;
>  
> +  adoptopenjdk-icedtea-web = icedtea_web;

We should `callPackage` the file as `adoptopenjdk-icedtea-web` and add an alias to `aliases.nix`
with
```
icedtea_web = adoptopenjdk-icedtea-web; # added YYYY-MM-DD
