From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_11: init at 11.0
Date: Sun, 21 Oct 2018 15:10:44 +0000
Message-ID: <48664.rc226866288@nixpkgs.nixlore.dev>
In-Reply-To: <48664.patch.91c746cacc3d@nixpkgs.nixlore.dev>
References: <48664@nixpkgs.nixlore.dev> <48664.patch.91c746cacc3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48664#discussion_r226866288
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -123,10 +123,16 @@ in {
>      sha256 = "09l4zqs74fqnazdsyln9x657mq3wsbgng9wpvq71yh26cv2sq5c6";
>    };
>  
> -  postgresql100 = common {
> +  postgresql10 = common {

I added a deprecation to aliases.nix, rather than a straight up alias, because I notice that that was the approach taken slightly further down for Ruby when the over-specific names were replaced by ones that actually reflected the versioning policy of Nixpkgs.
