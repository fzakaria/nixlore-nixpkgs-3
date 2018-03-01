From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untrunc: init at 2018.01.13
Date: Thu, 01 Mar 2018 17:52:57 +0000
Message-ID: <36167.rc171640006@nixpkgs.nixlore.dev>
In-Reply-To: <36167.rc171639281@nixpkgs.nixlore.dev>
References: <36167@nixpkgs.nixlore.dev> <36167.rc171639281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36167#discussion_r171640006
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/untrunc/default.nix b/pkgs/tools/video/untrunc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ gcc libav_12 ];
> +
> +  # Untrunc uses the internal libav headers 'h264dec.h' and 'config.h'.
> +  # The latter must be created through 'configure'.
> +  libavConfiguredSrc = libav_12.overrideAttrs (oldAttrs: {
> +    name = "libav-configured-src";
> +    outputs = [ "out" ];
> +    phases = [ "unpackPhase" "configurePhase" "copyConfiguredSrc" ];

Done. 
Should I rename `copyConfiguredSrc` to just `installPhase`?
