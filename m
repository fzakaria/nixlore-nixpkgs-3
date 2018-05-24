From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: fix compatibility issue with iostat
Date: Thu, 24 May 2018 21:29:54 +0000
Message-ID: <41035.rc190736756@nixpkgs.nixlore.dev>
In-Reply-To: <41035.rc190733470@nixpkgs.nixlore.dev>
References: <41035@nixpkgs.nixlore.dev> <41035.rc190733470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41035#discussion_r190736756
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/default.nix b/pkgs/tools/networking/dd-agent/default.nix
> @@ -38,6 +38,8 @@ in stdenv.mkDerivation rec {
>      sha256 = "1iqxvgpsqibqw3vk79158l2pnb6y4pjhjp2d6724lm5rpz4825lx";
>    };
>  
> +  patches = [ ./40103-iostat-fix.patch ];

@Mic92 The diff of the test does not apply cleanly (`dd-agent` is at a *much* newer version upstream than what we have packaged). Not sure if it's worth pursuing that vs. having the patch in nixpkgs for a short while (I'll follow up with a proper fix by updating the package version eventually, see #39808)
