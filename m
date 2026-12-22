From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] owncloud-client6: init at 6.0.3
Date: Tue, 22 Dec 2026 18:18:55 +0000
Message-ID: <605954.rc5021883862@nixpkgs.nixlore.dev>
In-Reply-To: <605954.patch.9ecf4d5cdf35@nixpkgs.nixlore.dev>
References: <605954@nixpkgs.nixlore.dev> <605954.patch.9ecf4d5cdf35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605954#discussion_r5021883862
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222181855.HScVQVULcohpwCrwqOThMSmn7AP_nK22QEzx2Jg7suI@z>

> diff --git a/pkgs/by-name/ow/owncloud-client6/package.nix b/pkgs/by-name/ow/owncloud-client6/package.nix
> @@ -0,0 +1,79 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "owncloud-client";
> +  version = "6.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "owncloud";
> +    repo = "client";
> +    tag = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
