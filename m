From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamer: fix darwin build
Date: Fri, 21 Jun 2019 22:49:49 +0000
Message-ID: <63627.rc296415112@nixpkgs.nixlore.dev>
In-Reply-To: <63627.patch.2962730b88aa@nixpkgs.nixlore.dev>
References: <63627@nixpkgs.nixlore.dev> <63627.patch.2962730b88aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63627#discussion_r296415112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10671,6 +10671,7 @@ in
>  
>    gst_all_1 = recurseIntoAttrs(callPackage ../development/libraries/gstreamer {
>      callPackage = newScope { libav = pkgs.ffmpeg_4; };
> +    inherit (darwin.apple_sdk.frameworks) CoreServices;

Perhaps we should add that to the scope on previous line?
