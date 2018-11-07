From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Post-RFC0035 cleanup
Date: Wed, 07 Nov 2018 08:57:57 +0000
Message-ID: <49843.rc231423494@nixpkgs.nixlore.dev>
In-Reply-To: <49843.patch.deb3ff9fb996@nixpkgs.nixlore.dev>
References: <49843@nixpkgs.nixlore.dev> <49843.patch.deb3ff9fb996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49843#discussion_r231423494
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feedreader/default.nix b/pkgs/applications/networking/feedreaders/feedreader/default.nix
> @@ -7,7 +7,7 @@ let
>    pname = "FeedReader";
>    version = "2.2";
>  in stdenv.mkDerivation {
> -  name = "${pname}-${version}";
> +  inherit pname version;

... Actually, I'll guess I'll extend [nix-linter](https://github.com/synthetica9/nix-linter) to do that review for me!
