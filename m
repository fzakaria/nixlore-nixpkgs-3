From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Matomo (module, package) updates
Date: Fri, 27 Sep 2019 21:17:59 +0000
Message-ID: <69342.rc329254689@nixpkgs.nixlore.dev>
In-Reply-To: <69342.patch.6ea626d3e256@nixpkgs.nixlore.dev>
References: <69342@nixpkgs.nixlore.dev> <69342.patch.6ea626d3e256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69342#discussion_r329254689
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/rename.nix b/nixos/modules/rename.nix
> @@ -134,6 +134,7 @@ with lib;
>      (mkRenamedOptionModule [ "services" "piwik" "enable" ] [ "services" "matomo" "enable" ])
>      (mkRenamedOptionModule [ "services" "piwik" "webServerUser" ] [ "services" "matomo" "webServerUser" ])
>      (mkRenamedOptionModule [ "services" "piwik" "phpfpmProcessManagerConfig" ] [ "services" "matomo" "phpfpmProcessManagerConfig" ])

Out of curiosity what happens if you have `services.piwik.phpfpmProcessManagerConfig` set in your `configuration.nix` with this branch? (ie. an option which has been renamed and then removed)
