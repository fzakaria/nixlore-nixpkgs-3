From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oidentd: 2.2.2 -> 2.3.1
Date: Sun, 04 Nov 2018 18:03:41 +0000
Message-ID: <49631.rc230598765@nixpkgs.nixlore.dev>
In-Reply-To: <49631.patch.49e97f8f8892@nixpkgs.nixlore.dev>
References: <49631@nixpkgs.nixlore.dev> <49631.patch.49e97f8f8892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49631#discussion_r230598765
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/identd/oidentd/default.nix b/pkgs/servers/identd/oidentd/default.nix
> @@ -2,18 +2,17 @@
>  
>  stdenv.mkDerivation rec {
>    name = "oidentd-${version}";
> -  version = "2.2.2";
> -
> -  CFLAGS = [ "--std=gnu89" ];
> +  version = "2.3.1";

This needs `flex` in `nativeBuildInputs` now:

```
nativeBuildInputs = [ flex ];
```
