From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shotcut: 18.06.02 -> 18.05.08
Date: Wed, 20 Jun 2018 14:16:53 +0000
Message-ID: <42300.rc196796492@nixpkgs.nixlore.dev>
In-Reply-To: <42300.rc196781363@nixpkgs.nixlore.dev>
References: <42300@nixpkgs.nixlore.dev> <42300.rc196781363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42300#discussion_r196796492
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/shotcut/default.nix b/pkgs/applications/video/shotcut/default.nix
> @@ -34,6 +35,13 @@ stdenv.mkDerivation rec {
>      sed "s_/usr/bin/nice_''${NICE}_" -i src/jobs/meltjob.cpp src/jobs/ffmpegjob.cpp
>    '';
>  
> +  patchFlags = "-p0";
> +  patches = [ (fetchpatch {
> +    url = https://github.com/mltframework/shotcut/files/2075592/shotcut-18.06.02-qt.patch.txt;

Don't know. Changed it.
