From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libeufin: fix and tidy source build
Date: Thu, 17 Dec 2026 10:52:32 +0000
Message-ID: <603615.rc4960983174@nixpkgs.nixlore.dev>
In-Reply-To: <603615.patch.acb0846a248a@nixpkgs.nixlore.dev>
References: <603615@nixpkgs.nixlore.dev> <603615.patch.acb0846a248a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603615#discussion_r4960983174
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217105232.CYdihP3uEyBBrO7PSWKU-TY8CjBPqQ72r3Tjf3D1ti4@z>

> diff --git a/pkgs/by-name/li/libeufin/package.nix b/pkgs/by-name/li/libeufin/package.nix
> @@ -19,17 +19,14 @@ stdenv.mkDerivation (finalAttrs: {
>    version = "1.3.0";
>  
>    src = fetchgit {
> -    url = "https://git-www.taler.net/libeufin.git/";
> +    url = "https://git.taler.net/libeufin.git/";

This was originally what we were using for taler sources, until it started hosting some video file instead of git sources. That's when we switched to the new `https://git-www.taler.net`, which the [project's homepage](https://www.taler.net/en/development.html) links to, but apparently that's part of their demo as it requires a taler wallet to access. Hope this url stays working, but if not we can try switching to `git://git.taler.net`.
