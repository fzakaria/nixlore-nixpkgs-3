From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: fix compatibility issue with iostat
Date: Thu, 24 May 2018 21:16:34 +0000
Message-ID: <41035.rc190733470@nixpkgs.nixlore.dev>
In-Reply-To: <41035.patch.e3903be9c35e@nixpkgs.nixlore.dev>
References: <41035@nixpkgs.nixlore.dev> <41035.patch.e3903be9c35e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41035#discussion_r190733470
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
> @@ -38,6 +38,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "1iqxvgpsqibqw3vk79158l2pnb6y4pjhjp2d6724lm5rpz4825lx";
>    };
>  
> +  patches = [ ./40103-iostat-fix.patch ];

Can you use fetchpatch of this commit instead? https://github.com/DataDog/dd-agent/commit/bfc3057fa68b2d6bbc223780c3933e893a6ba38f
