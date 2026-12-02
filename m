From: "telometto" <telometto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1
Date: Wed, 02 Dec 2026 21:45:35 +0000
Message-ID: <561724.rc4776517348@nixpkgs.nixlore.dev>
In-Reply-To: <561724.rc4768625228@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev> <561724.rc4768625228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724#discussion_r4776517348
X-GitHub-Login: telometto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261202214535.idYSzZUWebx6fJPKRomSNtDTT6F8ksHdBZ0hGM6HVP8@z>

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

Thank you for taking the time to review this. I have implemented the changes: rustdesk now exposes `libdrmtap` through `passthru` and `libdrmtap` inherits its version, revision, and hash.
