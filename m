From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 20:59:24 +0000
Message-ID: <46362.rc216820468@nixpkgs.nixlore.dev>
In-Reply-To: <46362.patch.33dab23255ce@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev> <46362.patch.33dab23255ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#discussion_r216820468
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -51,18 +51,16 @@ let
> [...]
> -  src = fetchgit {
> -    url = https://github.com/Mic92/alacritty.git;
> -    rev = "rev-${version}";
> -    sha256 = "0izvg7dwwb763jc6gnmn47i5zrkxvmh3vssn6vzrrmqhd4j3msmf";
> -    fetchSubmodules = true;
> +  version = "2018-08-05";
> +
> +  src = fetchFromGitHub {

I added this as a test, because it makes use of the new `.cargo/config`
