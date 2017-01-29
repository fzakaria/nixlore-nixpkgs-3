From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox-bin: Add gpg verification to updater
Date: Sun, 29 Jan 2017 18:16:21 +0000
Message-ID: <22270.rc98359136@nixpkgs.nixlore.dev>
In-Reply-To: <22270.patch.b70213d225e9@nixpkgs.nixlore.dev>
References: <22270@nixpkgs.nixlore.dev> <22270.patch.b70213d225e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22270#discussion_r98359136
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/update.nix b/pkgs/applications/networking/browsers/firefox-bin/update.nix
> @@ -5,19 +5,23 @@
> [...]
> +, basePath ? "pkgs/applications/networking/browsers/firefox-bin"
>  , baseUrl ? "http://archive.mozilla.org/pub/firefox/releases/"
>  }:
>  
>  let
>    version = (builtins.parseDrvName name).version;
>    isBeta = builtins.stringLength version + 1 == builtins.stringLength (builtins.replaceStrings ["b"] ["bb"] version);
>  in writeScript "update-${baseName}-bin" ''

could you please turn this ``writeScript`` which I created some time ago to normal ``mkDerivation`` so that nobody seems the horrible ``PATH`` trickery I had to do ;)
