From: "philipmw" <philipmw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bisq1: 1.10.10 -> 1.10.13
Date: Sat, 05 Dec 2026 19:28:03 +0000
Message-ID: <594509.rc4812924349@nixpkgs.nixlore.dev>
In-Reply-To: <594509.rc4759286325@nixpkgs.nixlore.dev>
References: <594509@nixpkgs.nixlore.dev> <594509.rc4759286325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594509#discussion_r4812924349
X-GitHub-Login: philipmw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261205192803.Z49GPSsf8liQKAAmX53DQBVlAot-pjBufao6z-KuEPo@z>

> diff --git a/pkgs/by-name/bi/bisq1/package.nix b/pkgs/by-name/bi/bisq1/package.nix
> @@ -209,14 +239,66 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # (native/linux/x64/tor.tar.xz) with the Tor binary from Nixpkgs. The
> -    # bundled tor is a dynamically-linked ELF expecting the
> -    # /lib64/ld-linux-x86-64.so.2 interpreter, which does not exist on NixOS.
> -    makeWrapper ${lib.getExe' tor "tor"} ./tor
> -    mkdir -p native/linux/x64
> -    tar -cf - ./tor | xz > native/linux/x64/tor.tar.xz
> -    zip opt/bisq/lib/app/tor-binary-linux64-*.jar native/linux/x64/tor.tar.xz >/dev/null
> +    # The Tor expert bundle inside the jar of the Tor library is built for a

Same as above - "expert bundle" is real.
