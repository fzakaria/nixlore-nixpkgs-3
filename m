From: "lightdiscord" <lightdiscord@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: init at 1.0.5-1
Date: Fri, 03 Aug 2018 07:21:23 +0000
Message-ID: <44346.rc207460753@nixpkgs.nixlore.dev>
In-Reply-To: <44346.rc207383082@nixpkgs.nixlore.dev>
References: <44346@nixpkgs.nixlore.dev> <44346.rc207383082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44346#discussion_r207460753
X-GitHub-Login: lightdiscord
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/protonmail-bridge/default.nix b/pkgs/applications/networking/protonmail-bridge/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +    name = "Desktop-Bridge";
> +    exec = "Desktop-Bridge";
> +    icon = "desktop-bridge";
> +    comment = stdenv.lib.replaceStrings ["\n"] [" "] meta.description;
> +    desktopName = "ProtonMail Bridge";
> +    genericName = "ProtonMail Bridge for Linux";
> +    categories = "Utility;Security;Network;Email";
> +  };

It was a way to have access to `meta.description`. But yep, I'm moving the declaration.
