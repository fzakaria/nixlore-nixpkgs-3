From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Thu, 11 Apr 2019 15:15:42 +0000
Message-ID: <53565.rc274476972@nixpkgs.nixlore.dev>
In-Reply-To: <53565.patch.44da7a16fe33@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev> <53565.patch.44da7a16fe33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565#discussion_r274476972
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/aws-xray-daemon/default.nix b/pkgs/tools/networking/aws-xray-daemon/default.nix
> @@ -0,0 +1,24 @@
> +{ stdenv, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  name = "aws-xray-daemon-${version}";
> +  version = "V3.0.0";

It's not typical to have the prefix of V in the version, even if it is in the tag or release name.
```suggestion
  version = "3.0.0";
```
