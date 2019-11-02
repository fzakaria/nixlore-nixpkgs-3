From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepass-keepassotpkeyprov: init at 2.6
Date: Sat, 02 Nov 2019 17:27:04 +0000
Message-ID: <57786.rc341819138@nixpkgs.nixlore.dev>
In-Reply-To: <57786.r310780409@nixpkgs.nixlore.dev>
References: <57786@nixpkgs.nixlore.dev> <57786.r310780409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57786#discussion_r341819138
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keepass-plugins/keepassotpkeyprov/default.nix b/pkgs/applications/misc/keepass-plugins/keepassotpkeyprov/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, buildEnv, fetchzip, mono }:
> +
> +let
> +  version = "2.6";
> +  drv = stdenv.mkDerivation {
> +    name = "keepassotpkeyprov-${version}";

```suggestion
    pname = "otpkeyprov";
    inherit version;
```

The plugin is listed as just `otpkeyprov` on KeePass website.
And the resulting attribute name [as listed on NixOS.org](https://nixos.org/nixos/packages.html?channel=nixpkgs-unstable&query=keepass-k) will then be `keepass-otpkeyprov`

This change would also mean rewriting the commit message to `keepass-otpkeyprov: init at 2.6`
