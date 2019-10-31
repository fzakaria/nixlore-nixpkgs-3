From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl support for polkit, add elogind
Date: Thu, 31 Oct 2019 15:47:25 +0000
Message-ID: <72057.rc341217125@nixpkgs.nixlore.dev>
In-Reply-To: <72057.rc341151789@nixpkgs.nixlore.dev>
References: <72057@nixpkgs.nixlore.dev> <72057.rc341151789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72057#discussion_r341217125
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -28,6 +32,14 @@ stdenv.mkDerivation rec {
> [...]
>        sha256 = "17lv7xj5ksa27iv4zpm4zwd4iy8zbwjj4ximslfq3sasiz9kxhlp";
>      })
> +  ] ++ stdenv.lib.optionals stdenv.hostPlatform.isMusl [
> +    # Make netgroup support optional (musl does not have it)
> +    # Upstream MR: https://gitlab.freedesktop.org/polkit/polkit/merge_requests/10
> +    # We use the version of the patch that Alpine uses successfully.
> +    (fetchpatch {
> +      url = "https://git.alpinelinux.org/aports/plain/main/polkit/make-innetgr-optional.patch?id=391e7de6ced1a96c2dac812e0b12f1d7e0ea705e";

Good point, done.
