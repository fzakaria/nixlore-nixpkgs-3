From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubberband: separateDebugInfo
Date: Sat, 19 Dec 2026 12:48:15 +0000
Message-ID: <604611.rc4987910596@nixpkgs.nixlore.dev>
In-Reply-To: <604611.patch.901b1cf5088e@nixpkgs.nixlore.dev>
References: <604611@nixpkgs.nixlore.dev> <604611.patch.901b1cf5088e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604611#discussion_r4987910596
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219124815.JThmpIoj6QNKB89Bf5JD37h9Xcpiugyyyoppt8Wcft0@z>

> diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
> @@ -74,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
> +  separateDebugInfo = true;

Without a reason, I'm against that because it will cause a longer build and less runtime performance.
