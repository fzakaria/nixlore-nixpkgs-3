From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/0]_ppsspp:_1.1.0_=E2=86=92_1.3?=
Date: Fri, 24 Mar 2017 03:52:39 +0000
Message-ID: <23970.rc107830847@nixpkgs.nixlore.dev>
In-Reply-To: <23970.rc106567534@nixpkgs.nixlore.dev>
References: <23970@nixpkgs.nixlore.dev> <23970.rc106567534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23970#discussion_r107830847
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/ppsspp/default.nix b/pkgs/misc/emulators/ppsspp/default.nix
> @@ -14,9 +14,9 @@ stdenv.mkDerivation rec{
>  
>    src = fetchgit {

I think PPSSPP needs to use fetchgit because the repo uses submodules and fetchFromGitHub currently [lacks submodule support](https://github.com/NixOS/nixpkgs/issues/15559).
