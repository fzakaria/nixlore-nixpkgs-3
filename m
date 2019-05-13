From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] infra-arcana: init at unstable-2019-04-22
Date: Mon, 13 May 2019 00:05:31 +0000
Message-ID: <61360.rc283161595@nixpkgs.nixlore.dev>
In-Reply-To: <61360.rc283136779@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev> <61360.rc283136779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360#discussion_r283161595
X-GitHub-Login: lightbulbjim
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

I feel that the patch gives better context and avoids ambiguity. I know if I was reading this derivation for the first time I would find the patch easier to grok than a `substituteInPlace` call.

It also avoids potential landmines if future versions of the source add more `__DATE__`s.

I'm happy to switch it to `substituteInPlace` if you want, but I do think the patch is the better option here. Thoughts?
