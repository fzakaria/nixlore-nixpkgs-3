From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial vdr plugin xineliboutput-2.1.0
Date: Fri, 14 Jun 2019 17:35:32 +0000
Message-ID: <63113.rc293908223@nixpkgs.nixlore.dev>
In-Reply-To: <63113.patch.10d9abb1eb11@nixpkgs.nixlore.dev>
References: <63113@nixpkgs.nixlore.dev> <63113.patch.10d9abb1eb11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63113#discussion_r293908223
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +    passthru.requiredXinePlugins = [ xineLib self ];
> +
> +    meta = with lib;{
> +      homepage = https://sourceforge.net/projects/xineliboutput/;
> +      description = "xine-lib based software output device for VDR.";
> +      maintainers = [ maintainers.ck3d ];
> +      license = licenses.gpl2;
> +      platforms = [ "i686-linux" "x86_64-linux" ];

Is it really limited to these two platforms? Or would `platforms.linux` work as well?
