From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: install launchd plist on darwin
Date: Wed, 08 Mar 2017 22:29:00 +0000
Message-ID: <23578.rc105040835@nixpkgs.nixlore.dev>
In-Reply-To: <23578.rc104806869@nixpkgs.nixlore.dev>
References: <23578@nixpkgs.nixlore.dev> <23578.rc104806869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23578#discussion_r105040835
X-GitHub-Login: nicknovitski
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

Huh, you're right, I found two that use `Library` and only one that used `System/Library`. Guess I didn't look closely enough the first time.  I'll change my patch to match the majority.
