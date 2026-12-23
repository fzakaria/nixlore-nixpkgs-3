From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 16:34:56 +0000
Message-ID: <606534.rc5035518135@nixpkgs.nixlore.dev>
In-Reply-To: <606534.patch.038c0fd429cf@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.patch.038c0fd429cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5035518135
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
> @@ -130,40 +123,62 @@ pythonPackages.buildPythonApplication (finalAttrs: {
> [...]
>    ];
>  
> +  makeWrapperArgs = [
> +    "--prefix"
> +    "PATH"
> +    ":"
> +    (lib.makeBinPath [ ffmpeg-headless ])
> +  ];

adding ffmpeg to the PATH removes ~450 lines of patch which needs to be updated each time music-assistant changes code around those lines. I think this is the right move.
