From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Wed, 25 Mar 2020 15:51:19 +0000
Message-ID: <82939.rc397964599@nixpkgs.nixlore.dev>
In-Reply-To: <82939.rc397901696@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.rc397901696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r397964599
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/linphone/default.nix b/pkgs/applications/networking/instant-messengers/linphone/default.nix
> @@ -1,61 +1,142 @@
> [...]
>    '';
>  
> -  meta = with stdenv.lib; {
> +  meta = with lib; {
>      homepage = https://www.linphone.org/;
>      description = "Open source SIP phone for voice/video calls and instant messaging";
> -    license = licenses.gpl2Plus;
> +    license = licenses.gpl3;

It's not necessarily an issue as there's no licensing conflict if there are files with GPL2+ and GPL3+ but the overall package is GPL3. But yeah, could be that they mean to license the whole package under GPL3+.
