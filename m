From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] maa-assistant-arknights: 5.24.2 -> 6.23.4
Date: Mon, 19 Oct 2026 03:19:45 +0000
Message-ID: <575756.rc4310048055@nixpkgs.nixlore.dev>
In-Reply-To: <575756.patch.c64463e66914@nixpkgs.nixlore.dev>
References: <575756@nixpkgs.nixlore.dev> <575756.patch.c64463e66914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575756#discussion_r4310048055
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261019031945.vKubLc3MNaZ6G29XmA6sHnhQMNa2jS8hn3wSMGZIjIg@z>

> diff --git a/pkgs/by-name/ma/maa-assistant-arknights/package.nix b/pkgs/by-name/ma/maa-assistant-arknights/package.nix
> @@ -57,19 +68,60 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    ./missing-unordered-map-include.patch
>    ];
> 
>    passthru.updateScript = ./update.sh;
> 
>    postPatch = ''
> -    cp -v ${fastdeploy.cmake}/Findonnxruntime.cmake cmake/
> +    substituteInPlace src/MaaCore/Config/OnnxSessions.cpp \

updtream
