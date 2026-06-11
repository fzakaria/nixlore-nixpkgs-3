From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lute: init at 1.0.0
Date: Thu, 11 Jun 2026 09:41:44 +0000
Message-ID: <511134.rc3394854842@nixpkgs.nixlore.dev>
In-Reply-To: <511134.rc3383752533@nixpkgs.nixlore.dev>
References: <511134@nixpkgs.nixlore.dev> <511134.rc3383752533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511134#discussion_r3394854842
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260611094144.b0bumEsUHz8G5S3_2qSYYc0Qwli4zuKIHhM73RhHlW0@z>

> diff --git a/pkgs/by-name/lu/lute/package.nix b/pkgs/by-name/lu/lute/package.nix
> @@ -0,0 +1,172 @@
> [...]
> +    ./dont-build-dependencies.patch
> +    ./rename-link-libraries.patch
> +    ./rename-crypto-symbols.patch
> +  ];
> +
> +  preConfigure = ''
> +    rm -rf lute/extern/*
> +    mv luau uSockets uWebSockets lute/extern

Sorry I don't quite get this part. Are you saying I should move the dependencies out of `srcs` and fetch them some other way, then copy them in?
