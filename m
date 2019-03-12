From: "amazari" <amazari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium (72): Add hardware video decoding using VAAPI
Date: Tue, 12 Mar 2019 12:09:11 +0000
Message-ID: <56973.rc264645712@nixpkgs.nixlore.dev>
In-Reply-To: <56973.rc263109367@nixpkgs.nixlore.dev>
References: <56973@nixpkgs.nixlore.dev> <56973.rc263109367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56973#discussion_r264645712
X-GitHub-Login: amazari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
> @@ -261,6 +268,8 @@ let
>      } // optionalAttrs pulseSupport {
>        use_pulseaudio = true;
>        link_pulseaudio = true;
> +    } // optionalAttrs (VAAPISupport && (versionRange "72" "73")) {

Done
