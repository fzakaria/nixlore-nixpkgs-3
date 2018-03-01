From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untrunc: init at 2018.01.13
Date: Thu, 01 Mar 2018 16:45:17 +0000
Message-ID: <36167.rc171620116@nixpkgs.nixlore.dev>
In-Reply-To: <36167.patch.f9f360883bd8@nixpkgs.nixlore.dev>
References: <36167@nixpkgs.nixlore.dev> <36167.patch.f9f360883bd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36167#discussion_r171620116
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/untrunc/default.nix b/pkgs/tools/video/untrunc/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  });
> +
> +  buildCommand = ''
> +    mkdir -p $out/bin
> +    g++ -o $out/bin/untrunc \
> +        -Wno-deprecated-declarations \
> +        $src/file.cpp $src/main.cpp $src/track.cpp $src/atom.cpp $src/mp4.cpp \
> +        -I$libavConfiguredSrc -lavformat -lavcodec -lavutil

Can you use `buildPhase` and `installPhase` here? We want to have at least fixup phase running unless there is a good reason not to.
