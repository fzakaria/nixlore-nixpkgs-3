From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kjv: init at unstable-2018-12-25
Date: Thu, 18 Jul 2019 03:35:02 +0000
Message-ID: <64565.rc304722657@nixpkgs.nixlore.dev>
In-Reply-To: <64565.rc304711950@nixpkgs.nixlore.dev>
References: <64565@nixpkgs.nixlore.dev> <64565.rc304711950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64565#discussion_r304722657
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kjv/default.nix b/pkgs/applications/misc/kjv/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "kjv";
> +  version = "20190311";
> +
> +  src = fetchFromGitHub {
> +    owner = "LukeSmithxyz";

I think the end-user could [override it](https://nixos.org/nixos/nix-pills/nixpkgs-overriding-packages.html) with the [patch](https://github.com/LukeSmithxyz/kjv/commit/b92b7622285d10464f9274f11e740bef90705bbc)
```nix
  kjv = pkgs.kjv.overrideAttrs (attrs: {
    patches = attrs.patches ++ [ /path/to/apocrypha.patch ];
  });
```
