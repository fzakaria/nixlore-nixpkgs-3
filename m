From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra-arcana: init at unstable-2019-04-22
Date: Sun, 12 May 2019 13:24:25 +0000
Message-ID: <61360.rc283136779@nixpkgs.nixlore.dev>
In-Reply-To: <61360@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360#discussion_r283136779
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/infra-arcana/release-date.patch b/pkgs/games/infra-arcana/release-date.patch
> @@ -0,0 +1,13 @@
> [...]
> + 
> + const std::string version_str = "v19.2";
> + 
> +-const std::string date_str = __DATE__;
> ++const std::string date_str = "Nov 6 2017";
> + 
> + const std::string tiles_img_name = "res/images/gfx_16x24.png";
> + const std::string logo_img_name = "res/images/main_menu_logo.png";

consider to fix `__DATE__` with something like a "substituteInPlace --replace" in a postPatch phase would avoid such patch.
