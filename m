From: "bobzhang" <bobzhang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: don't build a development binary
Date: Sun, 02 Feb 2020 09:54:31 +0000
Message-ID: <77726.rc373833252@nixpkgs.nixlore.dev>
In-Reply-To: <77726.rc366734650@nixpkgs.nixlore.dev>
References: <77726@nixpkgs.nixlore.dev> <77726.rc366734650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77726#discussion_r373833252
X-GitHub-Login: bobzhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/default.nix b/pkgs/development/compilers/bs-platform/default.nix
> @@ -23,6 +23,6 @@ in
>      platforms = platforms.all;
>      # Currently there is an issue with aarch build in hydra
>      # https://github.com/BuckleScript/bucklescript/issues/4091
> -    badPlatforms = platforms.aarch64;
> +    # badPlatforms = platforms.aarch64;

I am a bit lost, by reading the logs, it still seems to be a dev build, since cppo is running, in release build, cppo is not needed
