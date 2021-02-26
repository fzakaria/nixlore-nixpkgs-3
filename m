From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Fri, 26 Feb 2021 18:02:40 +0000
Message-ID: <83434.rc583820841@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc579672786@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc579672786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r583820841
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/cryptomator/default.nix b/pkgs/tools/security/cryptomator/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ autoPatchelfHook maven makeWrapper wrapGAppsHook jdk ];
> +  buildInputs = [ fuse packer jre glib ];
> +
> +  meta = with lib; {
> +    description = "Free client-side encryption for your cloud files";
> +    homepage = "https://cryptomator.org";

No. 

This is a bit of personal taste, but I think the most important info in `meta` is the homepage, since it is a primary source of information.
After this, the other attributes appear in alphabetic order, with longDescription right after description.
