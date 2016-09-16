From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkcs11-helper: git rev -> 1.11, openvpn w/ pkcs11-helper support
Date: Fri, 16 Sep 2016 13:32:23 +0000
Message-ID: <18650.rc79169183@nixpkgs.nixlore.dev>
In-Reply-To: <18650.rc79112938@nixpkgs.nixlore.dev>
References: <18650@nixpkgs.nixlore.dev> <18650.rc79112938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18650#discussion_r79169183
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openvpn/default.nix b/pkgs/tools/networking/openvpn/default.nix
> @@ -13,13 +17,14 @@ stdenv.mkDerivation rec {
> [...]
> -  '';
> +                  ++ optionals stdenv.isLinux [ pam systemd iproute ]
> +                  ++ optional pkcs11Support pkcs11helper;
> +
> +  configureFlags = optionals stdenv.isLinux [
> +    "--enable-systemd"
> +    "--enable-iproute2"
> +    "IPROUTE=${iproute}/sbin/ip" ''PKCS10_HELPER_LIBS="-lpkcs11-helper-1"'']

Oh oops. That's not supposed to be there at all—pkg-config should work fine.
