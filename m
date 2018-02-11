From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks: Add autoPatchelfHook
Date: Sun, 11 Feb 2018 06:00:21 +0000
Message-ID: <34506.rc167421856@nixpkgs.nixlore.dev>
In-Reply-To: <34506.patch.f82e752231e8@nixpkgs.nixlore.dev>
References: <34506@nixpkgs.nixlore.dev> <34506.patch.f82e752231e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34506#discussion_r167421856
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -79,6 +79,10 @@ with pkgs;
>      { deps = [ autoconf264 automake111x gettext libtool ]; }
>      ../build-support/setup-hooks/autoreconf.sh;
>  
> +  autoPatchelfHook = makeSetupHook

This takes an optional name parameter now, which would be a good idea.
