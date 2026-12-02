From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1
Date: Wed, 02 Dec 2026 11:10:48 +0000
Message-ID: <561724.rc4768625228@nixpkgs.nixlore.dev>
In-Reply-To: <561724.patch.7b7fc67422cb@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev> <561724.patch.7b7fc67422cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724#discussion_r4768625228
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202111048.5USFTgmSVJhrrkorzLnudTjR9bMYzBmlhNUZXBkkfdA@z>

> diff --git a/pkgs/by-name/li/libdrmtap/package.nix b/pkgs/by-name/li/libdrmtap/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  pname = "libdrmtap";
> +  version = "0.5.8";
> +
> +  src = fetchFromGitHub {
> +    name = "${finalAttrs.pname}-${finalAttrs.version}-source";
> +    owner = "rustdesk-org";
> +    repo = "libdrmtap";
> +    # Keep in sync with LIBDRMTAP_SHA_PINNED in RustDesk's build.py.

Rather than leaving this message, would it be possible to expose the rev & hash in RustDesk via `passthru`, so that they are linked together explicitly? Not sure if that's how such things are handled normally. Another alternative would be to merge the two packages into the same Nix file, so that there's no duplicate `src`.
