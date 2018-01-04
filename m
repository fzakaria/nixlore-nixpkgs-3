From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mendeley: misc cleanup/fixes
Date: Thu, 04 Jan 2018 17:33:31 +0000
Message-ID: <33396.rc159711030@nixpkgs.nixlore.dev>
In-Reply-To: <33396.rc159700626@nixpkgs.nixlore.dev>
References: <33396@nixpkgs.nixlore.dev> <33396.rc159700626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33396#discussion_r159711030
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/mendeley/default.nix b/pkgs/applications/office/mendeley/default.nix
> @@ -110,6 +118,7 @@ stdenv.mkDerivation {
>  
>      wrapProgram $out/bin/mendeleydesktop \
>        --add-flags "--unix-distro-build" \
> +      --set QTWEBENGINE_DISABLE_SANDBOX 1 \

Not sure, to be honest.  glibc update, maybe?
