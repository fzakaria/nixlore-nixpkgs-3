From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clementine: add gst_plugins to buildInputs so setup hooks work
Date: Wed, 17 Oct 2018 19:26:09 +0000
Message-ID: <42314.rc226064580@nixpkgs.nixlore.dev>
In-Reply-To: <42314.rc197136016@nixpkgs.nixlore.dev>
References: <42314@nixpkgs.nixlore.dev> <42314.rc197136016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42314#discussion_r226064580
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/clementine/default.nix b/pkgs/applications/audio/clementine/default.nix
> @@ -72,7 +72,8 @@ let
>      name = "clementine-free-${version}";
>      inherit src patches nativeBuildInputs postPatch;
>  
> -    buildInputs = buildInputs ++ [ makeWrapper ];
> +    # gst_plugins needed for setup-hooks
> +    buildInputs = buildInputs ++ [ makeWrapper gst_plugins ];

> Any good reason why this PR has stalled?

I guess that's my fault, I absolutely forgot about my comment which was likely the cause, sorry!

> if you want me to amend my approach as you suggest, just LMK; easy to do.

let me build the change locally and see if I this fixes the issue and report back. If so, I'd simply merge (and backport as this seems to affect 18.09 as well) your change :)
