From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 5.3.0 -> 5.3.1, add xmpp, fix tests
Date: Sat, 19 Dec 2026 20:34:32 +0000
Message-ID: <604756.rc4989815560@nixpkgs.nixlore.dev>
In-Reply-To: <604756.rc4989798754@nixpkgs.nixlore.dev>
References: <604756@nixpkgs.nixlore.dev> <604756.rc4989798754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604756#discussion_r4989815560
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
> @@ -55,14 +58,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
>      (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
>      (lib.cmakeBool "ENABLE_MEDIAPLAYER_QTMULTIMEDIA" stdenv.hostPlatform.isDarwin)
> +    (lib.cmakeBool "BUILD_XMPP_PLUGIN" withXmpp)
> +    (lib.cmakeBool "USE_SYSTEM_QXMPP" true)
>      (lib.cmakeBool "ENABLE_TESTING" finalAttrs.doCheck)
>    ]
>    ++

Appears to be the case.

https://github.com/martinrotter/rssguard/blob/1e124b08cfb017bff59f0ebbae9a2e774962ff62/CMakeLists.txt#L415

https://github.com/martinrotter/rssguard/blob/1e124b08cfb017bff59f0ebbae9a2e774962ff62/src/librssguard-xmpp/CMakeLists.txt#L32
