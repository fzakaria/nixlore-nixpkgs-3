From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untrunc: init at 2018.01.13
Date: Thu, 01 Mar 2018 17:50:19 +0000
Message-ID: <36167.rc171639281@nixpkgs.nixlore.dev>
In-Reply-To: <36167.patch.f9f360883bd8@nixpkgs.nixlore.dev>
References: <36167@nixpkgs.nixlore.dev> <36167.patch.f9f360883bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36167#discussion_r171639281
X-GitHub-Login: Mic92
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

`patchPhase` should be added here as well.
