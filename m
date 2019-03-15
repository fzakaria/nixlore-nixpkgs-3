From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: libdrm, mesa: convert to meson, bump to HEAD
Date: Fri, 15 Mar 2019 01:07:26 +0000
Message-ID: <57562.rc265820409@nixpkgs.nixlore.dev>
In-Reply-To: <57562@nixpkgs.nixlore.dev>
References: <57562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57562#discussion_r265820409
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -92,50 +89,46 @@ let self = stdenv.mkDerivation {
> [...]
> +    "-Dlibglvnd=true"
> +    "-Dgles1=true"
> +    "-Dgles2=true"
> +    "-Dglx-direct=true"
> +    (optional stdenv.isLinux "-Dglx=dri") #???
>      # https://bugs.freedesktop.org/show_bug.cgi?id=35268
> -    (enableFeature (!stdenv.hostPlatform.isMusl) "glx-tls")
> +    # (optional (!stdenv.hostPlatform.isMusl) "glx-tls") #?

not sure if this is still relevant, and/or what to do about it.
