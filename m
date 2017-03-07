From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: install launchd plist on darwin
Date: Tue, 07 Mar 2017 23:22:18 +0000
Message-ID: <23578.rc104806869@nixpkgs.nixlore.dev>
In-Reply-To: <23578.patch.44cf3c44b0b1@nixpkgs.nixlore.dev>
References: <23578@nixpkgs.nixlore.dev> <23578.patch.44cf3c44b0b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23578#discussion_r104806869
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsmasq/default.nix b/pkgs/tools/networking/dnsmasq/default.nix
> @@ -39,6 +39,11 @@ stdenv.mkDerivation rec {
>    # module can create it in Nix-land?
>    postInstall = ''
>      install -Dm644 trust-anchors.conf $out/share/dnsmasq/trust-anchors.conf
> +  '' + optionalString stdenv.isDarwin ''
> +    install -Dm644 contrib/MacOSX-launchd/uk.org.thekelleys.dnsmasq.plist \
> +      $out/System/Library/LaunchDaemons/uk.org.thekelleys.dnsmasq.plist

I'm pretty sure most other packages that have something like this put it in `$out/Library/LaunchDaemons`
