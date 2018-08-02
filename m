From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protonmail-bridge: init at 1.0.5-1
Date: Thu, 02 Aug 2018 21:38:09 +0000
Message-ID: <44346.rc207383082@nixpkgs.nixlore.dev>
In-Reply-To: <44346.patch.3f9edf1bd6a0@nixpkgs.nixlore.dev>
References: <44346@nixpkgs.nixlore.dev> <44346.patch.3f9edf1bd6a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44346#discussion_r207383082
X-GitHub-Login: infinisil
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

Minor thing: Can you move the desktopItem declaration into the `let in`? It's not actually needed as an attribute to the derivation, not sure why a lot of derivations do it nonetheless.

Other than that this PR looks perfect :)
