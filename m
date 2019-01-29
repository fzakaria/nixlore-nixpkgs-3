From: "vidbina" <vidbina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update ganttproject-bin from 2.7.2 to 2.8.10
Date: Tue, 29 Jan 2019 14:06:16 +0000
Message-ID: <54536.rc251845970@nixpkgs.nixlore.dev>
In-Reply-To: <54536.rc250802547@nixpkgs.nixlore.dev>
References: <54536@nixpkgs.nixlore.dev> <54536.rc250802547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54536#discussion_r251845970
X-GitHub-Login: vidbina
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

Hey @Mic92, I know some users that are still on some Thinkpads, wasn't too sure if they would prefer the anti-aliasing thing by default. In my case it all looks pleasant on my 4K display, but when I had a lower-res machine, I often preferred keeping AA disabled because it just fuzzied up the screen. But yeah... I could just keep AA on as a default.
