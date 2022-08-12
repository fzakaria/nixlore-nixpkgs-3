From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/languagetool-http: added services.languageToolHttp option
Date: Fri, 12 Aug 2022 12:24:50 +0000
Message-ID: <84115.rc944411210@nixpkgs.nixlore.dev>
In-Reply-To: <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
References: <84115@nixpkgs.nixlore.dev> <84115.patch.bcd463ce85cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84115#discussion_r944411210
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/languagetool.nix b/nixos/modules/services/web-apps/languagetool.nix
> @@ -0,0 +1,73 @@
> [...]
> +        PrivateMounts = true;
> +        PrivateUsers = true;
> +        ProtectClock = true;
> +        PrivateNetwork = !cfg.public;
> +        RestrictAddressFamilies = [ "AF_INET" "AF_INET6" ];
> +      };
> +    };
> +    users.users.langtool = {

Personal preference, but I'd rather call the user `languagetool`. It's not harmful to use the longer name (it's automated, after all) and it's clearer for what the user/group is intended, as `lang` is (at least for me) a common abbreviation for language - thus I don't associate the name `langtool` with `languagetool`.

Again - just my personal preference.
