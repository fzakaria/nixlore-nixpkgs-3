From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: support macOS
Date: Sun, 03 Mar 2019 02:34:36 +0000
Message-ID: <56740.rc261849386@nixpkgs.nixlore.dev>
In-Reply-To: <56740.rc261848081@nixpkgs.nixlore.dev>
References: <56740@nixpkgs.nixlore.dev> <56740.rc261848081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56740#discussion_r261849386
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/kitty/default.nix b/pkgs/applications/misc/kitty/default.nix
> @@ -19,12 +32,32 @@ buildPythonApplication rec {
> [...]
> +    Cocoa
> +    CoreGraphics
> +    Foundation
> +    IOKit
> +    Kernel
> +    OpenGL
> +    cf-private
> +    libpng

Yeah, I thought that was weird too. (Same with zlib.)

In this commit, I tried to avoid changing how kitty is built on Linux.
