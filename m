From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptomator: init at 1.5.13
Date: Fri, 26 Feb 2021 18:19:52 +0000
Message-ID: <83434.rc583830359@nixpkgs.nixlore.dev>
In-Reply-To: <83434.rc579672786@nixpkgs.nixlore.dev>
References: <83434@nixpkgs.nixlore.dev> <83434.rc579672786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83434#discussion_r583830359
X-GitHub-Login: primeos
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

> This is a bit of personal taste

IMO we should avoid this in reviews because personal tastes differ (and technically the order in a set doesn't matter). Just my 2¢.
