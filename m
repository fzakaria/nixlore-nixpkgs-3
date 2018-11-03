From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi: init at 0.16.2
Date: Sat, 03 Nov 2018 16:42:19 +0000
Message-ID: <49633.rc230560622@nixpkgs.nixlore.dev>
In-Reply-To: <49633.patch.08699733bbf3@nixpkgs.nixlore.dev>
References: <49633@nixpkgs.nixlore.dev> <49633.patch.08699733bbf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49633#discussion_r230560622
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pulumi/default.nix b/pkgs/tools/admin/pulumi/default.nix
> @@ -0,0 +1,31 @@
> +{ stdenv, fetchurl, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "pulumi-${version}";
> +  version = "v0.16.2";

```suggestion
  version = "0.16.2";
```

>  The version part of the name attribute _must_ start with a digit (following a dash)

From https://nixos.org/nixpkgs/manual/#sec-package-naming

Then use `v${version}` in the URLs
