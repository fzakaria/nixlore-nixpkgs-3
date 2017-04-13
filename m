From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openshot-qt: 2.2.0 -> 2.3.1
Date: Thu, 13 Apr 2017 13:09:55 +0000
Message-ID: <24868.rc111384000@nixpkgs.nixlore.dev>
In-Reply-To: <24868.patch.deeddbd495df@nixpkgs.nixlore.dev>
References: <24868@nixpkgs.nixlore.dev> <24868.patch.deeddbd495df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24868#discussion_r111384000
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/openshot-qt/default.nix b/pkgs/applications/video/openshot-qt/default.nix
> @@ -23,12 +25,9 @@ stdenv.mkDerivation rec {
>    installPhase = ''

If you override `installPhase`, the first line must be `runHook preInstall` and the last line must be `runHook postInstall`.
