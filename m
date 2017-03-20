From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Reintroduce pijul (at 0.3.0)
Date: Mon, 20 Mar 2017 08:26:12 +0000
Message-ID: <24113.rc106848901@nixpkgs.nixlore.dev>
In-Reply-To: <24113.patch.ea80c91bd3ed@nixpkgs.nixlore.dev>
References: <24113@nixpkgs.nixlore.dev> <24113.patch.ea80c91bd3ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24113#discussion_r106848901
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/pijul/default.nix b/pkgs/applications/version-management/pijul/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +with rustPlatform;
> +
> +buildRustPackage rec {
> +  name = "pijul-${version}";
> +  version = "0.3.0";
> +
> +  src = fetchurl {
> +    url = https://pijul.org/releases/pijul-0.3.tar.gz;

```
url = "https://pijul.org/releases/pijul-${version}.tar.gz";
```
