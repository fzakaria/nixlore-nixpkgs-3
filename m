From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/userborn: fix ordering cycle with a separate /var
Date: Mon, 28 Dec 2026 00:16:20 +0000
Message-ID: <591255.rc5069245212@nixpkgs.nixlore.dev>
In-Reply-To: <591255.patch.2deb82491468@nixpkgs.nixlore.dev>
References: <591255@nixpkgs.nixlore.dev> <591255.patch.2deb82491468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591255#discussion_r5069245212
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228001620.bFxeV6QAyeqA3cPmS4FQ413Mnds-QCeM0Dwr-JjegrQ@z>

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -53,7 +53,7 @@ let
>          mkdir -p $out
>          userborn ${userbornConfigJson} $out
>        '';
> -  previousConfigPath = "/var/lib/userborn/previous-userborn.json";
> +  previousConfigPath = "${cfg.passwordFilesLocation}/previous-userborn.json";

I find it quite ugly to put this directly into /etc but I find the whole mutable users thing ugly so I guess it's fine.
