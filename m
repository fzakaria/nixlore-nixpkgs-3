From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] V8 6.2.414.15
Date: Sun, 24 Sep 2017 17:25:33 +0000
Message-ID: <29726.rc140662316@nixpkgs.nixlore.dev>
In-Reply-To: <29726.rc140653132@nixpkgs.nixlore.dev>
References: <29726@nixpkgs.nixlore.dev> <29726.rc140653132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29726#discussion_r140662316
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/v8/6_x.nix b/pkgs/development/libraries/v8/6_x.nix
> @@ -0,0 +1,167 @@
> [...]
> +    ninja -C out.gn/x64.release/
> +  '';
> +
> +  enableParallelBuilding = true;
> +
> +  installPhase = ''
> +    install -vD out.gn/x64.release/d8 "$out/bin/d8"
> +    install -vD out.gn/x64.release/mksnapshot "$out/bin/mksnapshot"

Indeed it should, fixed
