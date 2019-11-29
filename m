From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint: 1.0 -> 1.90
Date: Fri, 29 Nov 2019 17:59:22 +0000
Message-ID: <74656.rc352218228@nixpkgs.nixlore.dev>
In-Reply-To: <74656@nixpkgs.nixlore.dev>
References: <74656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74656#discussion_r352218228
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint-thinkpad/default.nix b/pkgs/development/libraries/libfprint-thinkpad/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace libfprint/meson.build \
> +      --replace /bin/echo ${coreutils}/bin/echo
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://fprint.freedesktop.org/;
> +    description = "A library designed to make it easy to add support for consumer fingerprint readers";

Need to specify it's a fork and a different source url.
