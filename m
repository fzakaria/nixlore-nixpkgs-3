From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Thu, 11 May 2017 02:54:34 +0000
Message-ID: <25600.rc115896411@nixpkgs.nixlore.dev>
In-Reply-To: <25600.patch.407324faa9b1@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.patch.407324faa9b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r115896411
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,138 @@
> [...]
> +        --set PATH "${coreutils}/bin"
> +    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
> +             --set-rpath ${gcc-unwrapped.lib}/lib \
> +        $out/share/nylas-mail/resources/apm/bin/node
> +   '';
> +
> +   meta = with stdenv.lib; {
> +     description = "pen-source mail client built on the modern web with Electron, React, and Flux";

(truncated description)
