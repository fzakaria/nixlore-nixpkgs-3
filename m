From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.13.0 -> 0.14.0
Date: Fri, 16 Sep 2016 11:02:36 +0000
Message-ID: <18656.rc79147844@nixpkgs.nixlore.dev>
In-Reply-To: <18656.rc79142926@nixpkgs.nixlore.dev>
References: <18656@nixpkgs.nixlore.dev> <18656.rc79142926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18656#discussion_r79147844
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -93,6 +88,4 @@ stdenv.mkDerivation {
>  
>      runHook postInstall
>    '';
> -
> -  inherit (unwrapped) meta;

No, in Nix `{ inherit (foo) bar; }` desugars to `{ bar = foo.bar; }` and `{ inherit baz; }` to `{ baz = baz; }`. So with `inherit unwrapped;` this package would have an `unwrapped` attribute but not a `meta` attribute.
