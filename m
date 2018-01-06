From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Simplescreenrecorder: 0.3.8 -> 0.3.9
Date: Sat, 06 Jan 2018 02:36:26 +0000
Message-ID: <33497.rc160015198@nixpkgs.nixlore.dev>
In-Reply-To: <33497.patch.96507b7b569b@nixpkgs.nixlore.dev>
References: <33497@nixpkgs.nixlore.dev> <33497.patch.96507b7b569b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33497#discussion_r160015198
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
> @@ -24,8 +24,8 @@ stdenv.mkDerivation rec {
>      done
>    '';
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [  
> +  nativeBuildInputs = [ pkgconfig cmake ];

Could you also add `ninja` so that it is used as a builder?
