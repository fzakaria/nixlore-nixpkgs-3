From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update ganttproject-bin from 2.7.2 to 2.8.10
Date: Thu, 24 Jan 2019 22:29:59 +0000
Message-ID: <54536.rc250802547@nixpkgs.nixlore.dev>
In-Reply-To: <54536.patch.5c3c126b6514@nixpkgs.nixlore.dev>
References: <54536@nixpkgs.nixlore.dev> <54536.patch.5c3c126b6514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54536#discussion_r250802547
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ganttproject-bin/default.nix b/pkgs/applications/misc/ganttproject-bin/default.nix
> @@ -28,18 +30,20 @@ stdenv.mkDerivation rec {
>        categories = "Office;Application;";
>      };
>  
> +    javaOptions = []
> +      ++ lib.optional enableAntiAliasing "-Dawt.useSystemAAFontSettings=on";

That sounds like a reasonable default. How about removing the build flag and enable it by default?
It should be still possible to override this setting by passing the same flag with a different value, right?
