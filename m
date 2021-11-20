From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperspace: init at 1.1.4
Date: Sat, 20 Nov 2021 18:52:36 +0000
Message-ID: <73564.rc753703120@nixpkgs.nixlore.dev>
In-Reply-To: <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
References: <73564@nixpkgs.nixlore.dev> <73564.patch.b155ba0ce63b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73564#discussion_r753703120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyperspace/default.nix b/pkgs/applications/misc/hyperspace/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hyperspace";
> +  version = "1.1.4";
> +
> +  src = fetchurl {
> +    url = "https://github.com/hyperspacedev/${pname}/releases/download/v${version}/${pname}_${version}_amd64.deb";

```suggestion
    url = "https://github.com/hyperspacedev/hyperspace/releases/download/v${version}/hyperspace_${version}_amd64.deb";
```
easy to visit links are important if you want to research with one click if this can be build from source.
