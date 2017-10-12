From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] easyloggingpp: 9.95.0 -> 9.96.0
Date: Thu, 12 Oct 2017 10:33:11 +0000
Message-ID: <30337.rc144250752@nixpkgs.nixlore.dev>
In-Reply-To: <30337.patch.d12c93b62d7c@nixpkgs.nixlore.dev>
References: <30337@nixpkgs.nixlore.dev> <30337.patch.d12c93b62d7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30337#discussion_r144250752
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/easyloggingpp/default.nix b/pkgs/development/libraries/easyloggingpp/default.nix
> @@ -10,9 +13,22 @@ stdenv.mkDerivation rec {
> [...]
> +    cat << EOF > $out/lib/pkgconfig/easyloggingpp.pc
> +    Name: easyloggingpp
> +    Description: A C++ Logging Library
> +    Version: ${version}
> +    prefix=$out
> +    includedir=\''${prefix}/include
> +    Cflags: -I\''${includedir}
> +    EOF

I think it would be useful to provide this pkgconfig file also upstream.
Then users don't have to care which package manager they use to compile against easylogging.
