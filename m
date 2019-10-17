From: "MDeltaX" <MDeltaX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ripcord: init at 0.4.18
Date: Thu, 17 Oct 2019 15:57:19 +0000
Message-ID: <71066.rc336090717@nixpkgs.nixlore.dev>
In-Reply-To: <71066.rc334277620@nixpkgs.nixlore.dev>
References: <71066@nixpkgs.nixlore.dev> <71066.rc334277620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71066#discussion_r336090717
X-GitHub-Login: MDeltaX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/ripcord/default.nix b/pkgs/applications/networking/instant-messengers/ripcord/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    sha256 = "19nv5pq8643l57hr5bdgn84rrw3ak2p9s16gr202nvi62flnl44p";
> +  };
> +
> +  appimageContents = appimageTools.extractType2 {
> +    inherit name src;
> +  };
> +in appimageTools.wrapType2 rec {
> +  inherit name src;

https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L56
apparently nope
